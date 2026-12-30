d <- data.frame(
  module = c("login","search","config","form","parser"),
  issue  = c("SQL Injection","XSS","Hard-coded credentials",
             "Insecure input validation","Buffer overflow")
)

rule <- c("SQL Injection"             = "Critical",
          "XSS"                       = "Medium",
          "Hard-coded credentials"    = "High",
          "Insecure input validation" = "Low",
          "Buffer overflow"           = "Critical")

d$severity <- unname(rule[d$issue])
print(d, row.names = FALSE)

print(table(factor(d$severity,
                   levels = c("Low","Medium","High","Critical"))))