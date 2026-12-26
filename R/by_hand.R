# Regression from matrix operations -----------------------------------------

# Weighted least squares. Solves X'W(y - Xb) = 0.
wls_by_hand <- function(x, y, w = rep(1, length(y))) {
  bread <- solve(crossprod(x, w * x), tol = 1e-25)
  beta <- drop(bread %*% crossprod(x, w * y))
  resid <- drop(y - x %*% beta)
  sigma2 <- sum(w * resid^2) / (nrow(x) - ncol(x))
  list(
    beta = beta,
    vcov_model = sigma2 * bread,
    vcov_robust = bread %*% crossprod(x * w * resid) %*% bread
  )
}

# Weighted logistic regression by Newton-Raphson. Solves X'W(y - p) = 0.
logit_by_hand <- function(x, y, w = rep(1, length(y)),
                          start = rep(0, ncol(x)), tol = 1e-10) {
  beta <- start
  repeat {
    p <- drop(plogis(x %*% beta))
    bread <- solve(crossprod(x, w * p * (1 - p) * x), tol = 1e-25)
    step <- drop(bread %*% crossprod(x, w * (y - p)))
    beta <- beta + step
    if (max(abs(step * apply(abs(x), 2, max))) < tol) break
  }
  names(beta) <- colnames(x)
  list(
    beta = beta,
    fitted = drop(plogis(x %*% beta)),
    vcov_model = bread,
    vcov_robust = bread %*% crossprod(x * w * (y - p)) %*% bread
  )
}
