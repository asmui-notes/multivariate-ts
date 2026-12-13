# Runs automatically after `quarto render` (see post-render in _quarto.yml).
# Turns every page in docs/ into one self-contained .html file by placing the
# style sheets, scripts, figures, fonts and MathJax inside the file itself.
# Quarto's own option (embed-resources) is not used because, in a book, it also
# embeds the neighbouring chapters and the files become very large.

out <- Sys.getenv("QUARTO_PROJECT_OUTPUT_DIR", "docs")

mime <- c(css = "text/css", js = "text/javascript", png = "image/png",
          jpg = "image/jpeg", jpeg = "image/jpeg", svg = "image/svg+xml",
          gif = "image/gif", woff = "font/woff", woff2 = "font/woff2")

read_text  <- function(f) readChar(f, file.size(f), useBytes = TRUE)
data_uri   <- function(raw, ext) paste0("data:", mime[[ext]], ";base64,", xfun::base64_encode(raw))
file_ext   <- function(f) tolower(tools::file_ext(f))
is_local   <- function(u) !grepl("^(https?:|data:|//|#|javascript:|mailto:)", u)
drop_query <- function(u) sub("[?#].*$", "", u)

# replace every match of `pattern` in `x` by fun(match)
sub_all <- function(x, pattern, fun) {
  m <- gregexpr(pattern, x, perl = TRUE, useBytes = TRUE)
  regmatches(x, m) <- list(vapply(regmatches(x, m)[[1]], fun, "", USE.NAMES = FALSE))
  x
}

# a style sheet may itself point to fonts or images
css_uri <- function(f) {
  css <- sub_all(read_text(f), "url\\([^)]+\\)", function(u) {
    p <- gsub("^url\\([\"']?|[\"']?\\)$", "", u)
    g <- file.path(dirname(f), drop_query(p))
    if (is_local(p) && file.exists(g) && file_ext(g) %in% names(mime))
      paste0("url(\"", data_uri(g, file_ext(g)), "\")") else u
  })
  data_uri(charToRaw(css), "css")
}

# MathJax with its fonts placed inside the script
mathjax_uri <- function() {
  js <- sub_all(read_text("assets/mathjax/tex-chtml-full.js"), "%%URL%%/[A-Za-z0-9_-]+\\.woff",
                function(u) data_uri(file.path("assets/mathjax", basename(u)), "woff"))
  data_uri(charToRaw(js), "js")
}

cache <- new.env()
uri_of <- function(f) {
  key <- normalizePath(f)
  if (is.null(cache[[key]]))
    cache[[key]] <- if (file_ext(f) == "css") css_uri(f) else data_uri(f, file_ext(f))
  cache[[key]]
}

done <- "<!-- single-file page -->"

embed_page <- function(page) {
  x <- read_text(page)
  if (grepl(done, x, fixed = TRUE, useBytes = TRUE)) return(FALSE)   # packed in an earlier render
  swap <- function(tag) {
    url <- sub(".*?(?:src|href)=\"([^\"]*)\".*", "\\1", tag, perl = TRUE)
    if (!is_local(url)) return(tag)
    f   <- file.path(dirname(page), utils::URLdecode(drop_query(url)))
    if (!file.exists(f)) stop("Missing file for ", page, ": ", url)
    sub(paste0("\"", url, "\""), paste0("\"", uri_of(f), "\""), tag, fixed = TRUE)
  }
  x <- sub_all(x, "<script[^>]*\\ssrc=\"[^\"]*\"[^>]*>", swap)
  x <- sub_all(x, "<img[^>]*\\ssrc=\"[^\"]*\"[^>]*>", swap)
  x <- sub_all(x, "<link[^>]*rel=\"stylesheet\"[^>]*>", swap)

  x <- gsub("<script src=\"https://cdnjs.cloudflare.com/polyfill[^\"]*\"></script>", "", x, useBytes = TRUE)
  x <- sub_all(x, "https://cdn\\.jsdelivr\\.net/npm/mathjax@3/es5/tex-chtml-full\\.js", function(u) {
    if (is.null(cache$mathjax)) cache$mathjax <- mathjax_uri()
    cache$mathjax
  })
  x <- sub("</head>", paste0(done, "\n</head>"), x, fixed = TRUE, useBytes = TRUE)
  writeBin(charToRaw(x), page)
  TRUE
}

pages <- list.files(out, "\\.html$", recursive = TRUE, full.names = TRUE)
pages <- pages[!grepl("/(site_libs|[^/]*_files)/", pages)]
new <- vapply(pages, embed_page, TRUE)

# everything is now inside the pages, so the supporting folders are not needed
dirs <- list.dirs(out, recursive = TRUE)
unlink(dirs[grepl("(/site_libs|_files)$", dirs)], recursive = TRUE)

# tells GitHub Pages to publish the files as they are
file.create(file.path(out, ".nojekyll"))

cat(sprintf("Single-file pages: %d new, %d in total (largest %.1f MB)\n", sum(new), length(pages),
            max(file.size(pages)) / 1024^2))
