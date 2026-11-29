#' Check Missing Values
#'
#' Identifies the number and percentage of missing values
#' in each column of a data frame.
#'
#' @param data A data frame to be checked for missing values.
#'
#' @return A data frame containing variable names, missing
#' value counts, and missing value percentages.
#'
#' @examples
#' check_missing(airquality)
#'
#' @export
check_missing <- function(data) {

  if (!is.data.frame(data)) {
    stop("Input must be a data frame.")
  }

  if (nrow(data) == 0) {
    stop("The data frame must contain at least one row.")
  }

  missing_count <- colSums(is.na(data))

  missing_percent <- round(colMeans(is.na(data)) * 100, 2)

  data.frame(
    Variable = names(data),
    Missing_Count = missing_count,
    Missing_Percent = missing_percent,
    row.names = NULL
  )
}
