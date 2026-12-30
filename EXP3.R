d <- data.frame(
  Phase = c("Design","Coding","Testing","Deployment","Production"),
  Count = c(30,45,25,12,8)
)

d$Percent <- round(100 * d$Count / sum(d$Count), 2)
print(d, row.names = FALSE)

barplot(d$Count,
        names.arg = d$Phase,
        main = "Vulnerabilities by Phase",
        ylab = "Vulnerabilities",
        col = "PINK",
        cex.names = 0.8)