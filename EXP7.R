d <- data.frame(
  id        = 1:10,
  severity  = c("Low","High","Medium","Critical","Low",
                "Medium","High","Medium","Low","Medium"),
  component = rep(c("Web","API","DB","Auth","UI"), 2),
  status    = rep(c("Open","Fixed"), 5)
)

n <- table(factor(d$severity, levels = c("Low","Medium","High","Critical")))
print(n)

pie(n, labels = paste(names(n), n), main = "Vulnerabilities by severity")