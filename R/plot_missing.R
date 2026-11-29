#' Visualize Missing Values
#'
#' Creates a bar chart showing the percentage of
#' missing values in each variable of a data frame.
#'
#' @param data A data frame to be visualized.
#'
#' @return A ggplot object displaying missing value percentages.
#'
#' @examples
#' plot_missing(airquality)
#'
#'#' @importFrom rlang .data
#'
#' @export
plot_missing <- function(data) {

  missing_data <- check_missing(data)

  ggplot2::ggplot(
    missing_data,
    ggplot2::aes(
      x = .data$Variable,
      y = .data$Missing_Percent
    )
  ) +
    ggplot2::geom_col(fill = "#287D8E", width = 0.65) +
    ggplot2::coord_flip() +
    ggplot2::labs(
      title = "Missing Values by Variable",
      subtitle = "Data Quality Assessment",
      x = "Variable",
      y = "Missing Values (%)"
    ) +
    ggplot2::theme_minimal()
}
