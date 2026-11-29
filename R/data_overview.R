#' Dataset Overview
#'
#' Provides a summary of a dataset, including its dimensions,
#' variable names, data types, and number of unique values.
#'
#' @param data A data frame to be summarized.
#'
#' @return A list containing the number of rows,
#' number of columns, and a table of variable information.
#'
#' @examples
#' data_overview(iris)
#'
#' @export
data_overview <- function(data) {

  if (!is.data.frame(data)) {
    stop("Input must be a data frame.")
  }

  variable_info <- data.frame(
    Variable = names(data),
    Data_Type = vapply(data, function(x) {
      paste(class(x), collapse = ", ")
    }, character(1)),
    Unique_Values = vapply(data, function(x) {
      length(unique(x[!is.na(x)]))
    }, integer(1)),
    row.names = NULL
  )

  list(
    Rows = nrow(data),
    Columns = ncol(data),
    Variable_Information = variable_info
  )
}
