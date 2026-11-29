sample_sales <- data.frame(
  Order_ID = c(101, 102, 103, 104, 105,
               106, 107, 108, 109, 109),

  Product = c("Laptop", "Mouse", "Keyboard",
              "Monitor", "Mouse", "Laptop",
              "Keyboard", "Monitor", "Mouse", "Mouse"),

  Quantity = c(2, 3, 2, 1, NA, 2, 3, 50, 2, 2),

  Unit_Price = c(800, 25, 45, 200, 25,
                 850, NA, 210, 25, 25),

  Region = c("South", "North", "East", "West",
             NA, "South", "East", "West",
             "North", "North")
)

usethis::use_data(sample_sales, overwrite = TRUE)
