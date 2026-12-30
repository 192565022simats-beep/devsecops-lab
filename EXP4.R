d <- data.frame(
  stage = rep(c("Coding","Testing","Production"), each = 4),
  hours = c(2,3,2,4,
            6,8,7,9,
            20,24,18,30)
)

a <- tapply(d$hours,
            factor(d$stage, levels = c("Coding","Testing","Production")),
            mean)
print(a)

cat("Early detection reduces effort:", all(diff(a) > 0), "\n")