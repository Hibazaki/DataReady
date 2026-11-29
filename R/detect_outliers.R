#' Detect Outliers
#'
#' Identifies potential outliers in a numeric vector
#' using the interquartile range (IQR) method.
#'
#' @param x A numeric vector.
#'
#' @return A list containing the lower bound, upper bound,
#' outlier count, and outlier values.
#'
#' @examples
#' detect_outliers(c(10, 12, 13, 15, 16, 100))
#'
#' @export
detect_outliers <- function(x) {

  if (!is.numeric(x)) {
    stop("Input must be numeric.")
  }

  x <- x[is.finite(x)]

  if (length(x) < 4) {
    stop("At least four finite numeric values are required.")
  }

  Q1 <- stats::quantile(x, 0.25, names = FALSE)
  Q3 <- stats::quantile(x, 0.75, names = FALSE)

  iqr <- Q3 - Q1

  lower_bound <- Q1 - 1.5 * iqr
  upper_bound <- Q3 + 1.5 * iqr

  outliers <- x[x < lower_bound | x > upper_bound]

  list(
    Lower_Bound = lower_bound,
    Upper_Bound = upper_bound,
    Outlier_Count = length(outliers),
    Outlier_Values = outliers
  )
}
