#' Sample Retail Sales Dataset
#'
#' A fictional retail sales dataset designed to demonstrate
#' data quality assessment. It contains intentional missing
#' values, duplicate records, and potential outliers.
#'
#' @format A data frame with 10 rows and 5 variables:
#' \describe{
#'   \item{Order_ID}{Order identification number.}
#'   \item{Product}{Name of the product purchased.}
#'   \item{Quantity}{Number of units purchased.}
#'   \item{Unit_Price}{Price per unit in US dollars.}
#'   \item{Region}{Geographic sales region.}
#' }
#'
#' @source Synthetic data created for demonstration purposes.
#'
#' @examples
#' data(sample_sales)
#' quality_report(sample_sales)
#' plot_missing(sample_sales)
"sample_sales"
