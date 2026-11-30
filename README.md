# DataReady

## Overview

DataReady is an R package designed to help users assess data quality before performing data analysis, visualization, or machine learning. It identifies missing values, duplicate records, and potential outliers while providing information about dataset structure.

The package combines several common data quality assessment tasks into one simple workflow.

## Installation

Install DataReady directly from GitHub:

```r
install.packages("devtools")
devtools::install_github("Hibazaki/DataReady")
```

Load the package:

```r
library(DataReady)
```

## Package Functions

| Function | Description |
|---|---|
| `check_missing()` | Calculates missing value counts and percentages. |
| `check_duplicates()` | Identifies duplicate records. |
| `detect_outliers()` | Detects potential outliers using the IQR method. |
| `data_overview()` | Summarizes dataset dimensions, variable types, and unique values. |
| `plot_missing()` | Visualizes missing value percentages. |
| `quality_report()` | Combines data quality findings into a comprehensive report. |

## Example

DataReady includes a synthetic retail sales dataset called `sample_sales`. The dataset contains intentional missing values, duplicate records, and potential outliers.

```r
library(DataReady)

data(sample_sales)

report <- quality_report(sample_sales)

print(report)

summary(report)

plot_missing(sample_sales)
```

The summary identifies:

- 10 rows and 5 columns
- 3 missing values
- 3 columns containing missing values
- 1 duplicate record
- 3 potential outlier values

## Classes and Methods

DataReady uses an S3 class called `dataready_report`.

The package includes two S3 methods:

- `print.dataready_report()` displays a formatted data quality report.
- `summary.dataready_report()` returns a concise table of key data quality metrics.

The S3 class allows users to access individual assessment results while also providing readable reports.

## Design and Benefits

DataReady is designed for students, researchers, data analysts, and R beginners. Unlike using several separate R commands, DataReady combines common data quality assessment tasks into a consistent workflow.

The package identifies potential data quality issues without automatically modifying the original dataset. This allows users to make informed decisions about data cleaning.

Potential outliers are flagged for further investigation and are not necessarily errors.

## Dependencies

- ggplot2
- rlang
- stats

## License

DataReady is distributed under the MIT License.

## Author

Hiba Zaki

## AI Use Statement

I used ChatGPT throughout the development of this package to help with its structure and organization. I also used ChatGPT to help with documentation, explain programming concepts, assist with debugging, and draft the README section. I implemented the suggested code in RStudio, executed and tested the functions, reviewed their outputs, resolved package check issues, and managed the GitHub repository and commits.
