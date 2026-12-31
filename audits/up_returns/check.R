root <- "audits/up_returns"
expected <- read.csv(file.path(root, "comparison.csv"))
columns <- c("base", "five", "all")
values <- lapply(columns, function(scenario) {
  load_table <- function(name) {
    read.csv(file.path(root, "results", scenario, paste0(name, ".csv")))
  }
  x <- subset(load_table("receiving_estimates"), variant == "primary")
  stopifnot(nrow(x) == 8, all(x$boot_draws == 9999),
    max(abs(p.adjust(x$boot_p, "holm") - x$holm_boot_p)) < 1e-8)
  z <- subset(x, state == "up" & wave == 2005)
  c(100 * z$estimate[z$outcome == "linked_wife_share"], z$estimate[z$outcome == "mean_gap"])
})
actual <- do.call(cbind, values)
stopifnot(identical(dim(actual), c(nrow(expected), 3L)),
          all(is.finite(actual)), max(abs(actual - as.matrix(expected[columns]))) < 1e-7)
print(expected, row.names = FALSE)
