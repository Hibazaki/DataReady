#' Check Duplicate Records
#'
#' Identifies duplicate rows in a data frame and
#' calculates the number and percentage of duplicates.
#'
#' @param data A data frame to be checked for duplicates.
#'
#' @return A list containing the duplicate count,
#' duplicate percentage, and duplicate rows.
#'
#' @examples
#' check_duplicates(iris)
#'
#' @export
check_duplicates <- function(data) {

  if (!is.data.frame(data)) {
    stop("Input must be a data frame.")
  }

  if (nrow(data) == 0) {
    stop("The data frame must contain at least one row.")
  }

  duplicate_rows <- duplicated(data)

  duplicate_count <- sum(duplicate_rows)

  duplicate_percent <- round(
    duplicate_count / nrow(data) * 100, 2
  )

  list(
    Duplicate_Count = duplicate_count,
    Duplicate_Percent = duplicate_percent,
    Duplicate_Rows = data[duplicate_rows, , drop = FALSE]
  )
}
