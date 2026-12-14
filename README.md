# Multivariate Time Series Analysis and Forecasting

A book project by Muhammad Asmu'i bin Abdul Rahim. **Status:** Chapters 1 to 16 of the web version are drafted. The appendices have headings, a table of sources for each section and a reference list, but no body text yet. The print version is still a skeleton.

It assumes knowledge of stationarity, the ACF and PACF, and ARIMA models.

## Chapters

| No. | Title | Part | File name |
|--:|:--|:--|:--|
| 1 | Introduction to Multivariate Time Series | Foundations | `01-introduction` |
| 2 | Exploring Multivariate Data | Foundations | `02-exploring` |
| 3 | Vector Stochastic Processes | Foundations | `03-stochastic` |
| 4 | The VAR Model | Vector Autoregressive Models | `04-var` |
| 5 | Estimation and Model Checking | Vector Autoregressive Models | `05-estimation` |
| 6 | Interpreting a VAR | Vector Autoregressive Models | `06-structural-analysis` |
| 7 | Forecasting with VAR Models | Vector Autoregressive Models | `07-forecasting` |
| 8 | Unit Roots and Spurious Regression | Non-Stationary Series and Long-Run Relationships | `08-unit-roots` |
| 9 | Cointegration and Error Correction | Non-Stationary Series and Long-Run Relationships | `09-cointegration` |
| 10 | Vector Error Correction Models | Non-Stationary Series and Long-Run Relationships | `10-vecm` |
| 11 | VARMA and VARX Models | Extensions | `11-varma-varx` |
| 12 | Structural VAR | Extensions | `12-svar` |
| 13 | Multivariate Volatility Models | Extensions | `13-volatility` |
| 14 | Further Topics | Extensions | `14-further-topics` |
| 15 | Case Study: Malaysian Economic Data | Application | `15-case-study` |
| 16 | Choosing a Model for the Research Objective | Conclusion | `16-conclusion` |

The full list of sections is in [TOC.md](TOC.md).

## Folder layout

| Path | Contents |
|:--|:--|
| `_quarto.yml`, `references.qmd` | Web version: settings and references page |
| `index.qmd`, `preface.qmd` | Web version: cover page (chapter links and required R packages) and preface |
| `single-file.R`, `assets/mathjax/` | Web version: turns every page into one self-contained `.html` file after rendering |
| `chapters/`, `appendices/` | Web version: one `.qmd` file per chapter |
| `references.bib`, `apa.csl` | Web version: bibliography and APA 7th style |
| `chapter-refs.lua` | Web version: prints the reference list at the end of each chapter |
| `_notation.qmd` | Web version: notation commands, included at the top of a chapter |
| `data/` | Web version: data files |
| `latex/main.tex` | Print version: the master file |
| `latex/preamble.tex` | Packages, theorem environments and notation |
| `latex/chapters/`, `latex/appendices/` | Print version: one `.tex` file per chapter |
| `latex/references.bib` | Bibliography for the print version |
| `latex/figures/` | Figures for the print version |

## Build

Web version (needs [Quarto](https://quarto.org)), output in `docs/`. Open `docs/index.html` for the cover page. Each chapter is one file in `docs/chapters/` that includes its own figures, styles and equations, so it can be shared separately:

```bash
quarto render
```

Print version (needs a TeX distribution), output in `latex/main.pdf`:

```bash
cd latex && latexmk -pdf main.tex
```

## Writing conventions

- The web and print versions are **separate sources**. A change to one is not copied to the other.
- Use the notation commands in `latex/preamble.tex` (print) or `_notation.qmd` (web), for example `\y`, `\eps`, `\Phib` and `\Sig`.
- Cite with `[@key]` and add the entry to `references.bib`. It then appears in the chapter list and on the References page automatically.
- Every section needs at least one source in the table "Sources and further reading" at the end of its chapter.
- Quarto caches the R output in `_freeze/`. After changing `_notation.qmd` or a file in `data/`, delete `_freeze/` and render again.
- File names match between `chapters/` and `latex/chapters/`.
- If you add or rename a chapter, update `_quarto.yml`, `index.qmd`, `latex/main.tex`, `TOC.md` and this file.
- If a chapter uses a new R package, add it to the table and the install code in `index.qmd`.
