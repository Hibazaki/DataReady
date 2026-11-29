#' Summarize a Data Quality Report
#'
#' Provides a concise summary of the main data quality
#' findings, including missing values, duplicate records,
#' and potential outliers.
#'
#' @param object An object of class dataready_report.
#' @param ... Additional arguments.
#'
#' @return A data frame containing key data quality metrics.
#'
#' @examples
#' report <- quality_report(airquality)
#' summary(report)
#'
#' @export
summary.dataready_report <- function(object, ...) {

  data.frame(
    Metric = c(
      "Total rows",
      "Total columns",
      "Total missing values",
      "Columns with missing values",
      "Duplicate records",
      "Total potential outliers",
      "Numeric columns not assessed"
    ),
    Value = c(
      object$Overview$Rows,
      object$Overview$Columns,
      sum(object$Missing$Missing_Count),
      sum(object$Missing$Missing_Count > 0),
      object$Duplicates$Duplicate_Count,
      sum(object$Outliers, na.rm = TRUE),
      sum(is.na(object$Outliers))
    )
  )
}
