# 1. Store the data
d <- data.frame(
  Activity     = c("Code review", "SAST", "DAST", "SCA", "Secret scan"),
  DevOps       = c(3, 0, 0, 1, 0),
  SecureDevOps = c(5, 4, 3, 3, 2)
)

# 2. Show the table
print(d, row.names = FALSE)

# 3. Calculate total, mean, max and min
print(sapply(d[-1], function(x)
  c(Total = sum(x), Mean = mean(x), Max = max(x), Min = min(x))))

# 4. Draw the grouped bar chart
barplot(t(as.matrix(d[-1])), beside = TRUE,
        names.arg = d$Activity,
        legend.text = names(d)[-1],
        cex.names = 0.8, ylab = "Count",
        main = "DevOps vs Secure DevOps")