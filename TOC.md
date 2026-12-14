# Multivariate Time Series Analysis and Forecasting

Draft table of contents

Preface

## Part I: Foundations

**Chapter 1. Introduction to Multivariate Time Series**

- 1.1 From one series to many
- 1.2 Endogenous and exogenous variables
- 1.3 Types of relationship: feedback and lead-lag
- 1.4 Multiple linear regression and the VAR model
- 1.5 Examples from economics and business
- 1.6 Outline of the modelling process

**Chapter 2. Exploring Multivariate Data**

- 2.1 Preparing series with a common time index
- 2.2 Time plots and scatterplot matrices
- 2.3 Transformations and differencing
- 2.4 Cross-correlation function
- 2.5 Pre-whitening

**Chapter 3. Vector Stochastic Processes**

- 3.1 Mean vector and covariance matrices
- 3.2 Weak stationarity
- 3.3 Cross-correlation matrices
- 3.4 Vector white noise
- 3.5 Moving average representation
- 3.6 Portmanteau tests

## Part II: Vector Autoregressive Models

**Chapter 4. The VAR Model**

- 4.1 VAR(1) in equation and matrix form
- 4.2 VAR($p$) and the companion form
- 4.3 Stability conditions
- 4.4 Moments of a stationary VAR
- 4.5 Number of parameters

**Chapter 5. Estimation and Model Checking**

- 5.1 Least squares and maximum likelihood
- 5.2 Lag order selection
- 5.3 Restricted and subset VAR
- 5.4 Residual diagnostics
- 5.5 Parameter stability

**Chapter 6. Interpreting a VAR**

- 6.1 Granger causality
- 6.2 Impulse response functions
- 6.3 Orthogonalisation and variable ordering
- 6.4 Forecast error variance decomposition

**Chapter 7. Forecasting with VAR Models**

- 7.1 One-step and multi-step forecasts
- 7.2 Forecast intervals
- 7.3 Accuracy measures and hold-out evaluation
- 7.4 Comparison with univariate ARIMA
- 7.5 Conditional forecasts and scenarios

## Part III: Non-Stationary Series and Long-Run Relationships

**Chapter 8. Unit Roots and Spurious Regression**

- 8.1 Trend and difference stationarity
- 8.2 Unit root and stationarity tests
- 8.3 Order of integration
- 8.4 Spurious regression

**Chapter 9. Cointegration and Error Correction**

- 9.1 Long-run equilibrium
- 9.2 Engle-Granger two-step method
- 9.3 Error correction model
- 9.4 Limits of the single-equation approach

**Chapter 10. Vector Error Correction Models**

- 10.1 From VAR to VECM
- 10.2 Johansen trace and maximum eigenvalue tests
- 10.3 Deterministic terms
- 10.4 Estimation and interpretation
- 10.5 Forecasting with a VECM

## Part IV: Extensions

**Chapter 11. VARMA and VARX Models**

- 11.1 Vector moving average models
- 11.2 VARMA and the identification problem
- 11.3 Exogenous variables: VARX

**Chapter 12. Structural VAR**

- 12.1 Contemporaneous relationships
- 12.2 Identification restrictions
- 12.3 Structural impulse responses

**Chapter 13. Multivariate Volatility Models**

- 13.1 Conditional covariance matrices
- 13.2 VECH and BEKK models
- 13.3 Constant and dynamic conditional correlation

**Chapter 14. Nonlinear Time Series Models**

- 14.1 Linear and nonlinear time series
- 14.2 Testing for nonlinearity
- 14.3 Threshold autoregressive models
- 14.4 Smooth transition autoregressive models
- 14.5 Markov switching models
- 14.6 Multivariate nonlinear models

**Chapter 15. Further Topics**

- 15.1 Bayesian VAR
- 15.2 State space models and the Kalman filter
- 15.3 Dynamic factor models
- 15.4 Machine learning approaches

## Part V: Application

**Chapter 16. Case Study: Malaysian Economic Data**

- 16.1 Research question and data
- 16.2 Exploration and unit root tests
- 16.3 Choosing VAR in levels, VAR in differences or VECM
- 16.4 Model building and diagnostics
- 16.5 Interpretation and forecasting
- 16.6 Reporting the results

## Part VI: Conclusion

**Chapter 17. Choosing a Model for the Research Objective**

- 17.1 From the research objective to the model
- 17.2 The wording of the objective
- 17.3 Example research objectives for each model
- 17.4 Common mismatches between objective and model
- 17.5 Concluding remarks

## Appendices

**Appendix A. Matrix Algebra Review**: Matrix operations; Eigenvalues and eigenvectors; Kronecker product and vec operator

**Appendix B. R Packages for Multivariate Time Series**: fable and fpp3; vars and urca; tsDyn and rmgarch

**Appendix C. Datasets**: Data sources; Variable descriptions

Each chapter ends with a summary, exercises, a table of sources for every section and its own reference list. The full list of references follows the last chapter.
