#' Print a Data Quality Report
#'
#' Displays a formatted data quality report.
#'
#' @param x An object of class dataready_report.
#' @param ... Additional arguments.
#'
#' @return The original report object, invisibly.
#'
#' @examples
#' report <- quality_report(airquality)
#' print(report)
#'
#' @export
print.dataready_report <- function(x, ...) {

  cat("================================\n")
  cat("     DataReady Quality Report\n")
  cat("================================\n")

  cat("\nDataset Overview\n")
  cat("Rows:", x$Overview$Rows, "\n")
  cat("Columns:", x$Overview$Columns, "\n")

  cat("\nMissing Values\n")
  print(x$Missing, row.names = FALSE)

  cat("\nDuplicate Records\n")
  cat("Count:", x$Duplicates$Duplicate_Count, "\n")
  cat("Percentage:", x$Duplicates$Duplicate_Percent, "%\n")

  cat("\nOutlier Counts\n")
  print(x$Outliers)

  cat("\n================================\n")

  invisible(x)
}
