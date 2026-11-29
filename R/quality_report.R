#' Generate a Data Quality Report
#'
#' Combines dataset information, missing values,
#' duplicate records, and numeric outlier counts
#' into a comprehensive data quality report.
#'
#' @param data A data frame to be assessed.
#'
#' @return An S3 object of class dataready_report
#' containing the results of the data quality assessment.
#'
#' @examples
#' quality_report(airquality)
#'
#' @export
quality_report <- function(data) {

  overview <- data_overview(data)
  missing <- check_missing(data)
  duplicates <- check_duplicates(data)

  numeric_data <- data[vapply(data, is.numeric, logical(1))]

  outlier_counts <- vapply(numeric_data, function(x) {
    if (sum(is.finite(x)) < 4) {
      return(NA_integer_)
    }

    detect_outliers(x)$Outlier_Count
  }, integer(1))

  report <- list(
    Overview = overview,
    Missing = missing,
    Duplicates = duplicates,
    Outliers = outlier_counts
  )

  class(report) <- "dataready_report"

  report
}
