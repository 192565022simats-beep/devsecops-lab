d <- data.frame(
  project = c("P1","P2","P3","P4"),
  input   = c(1,1,0,1),
  auth    = c(1,1,1,0),
  access  = c(1,0,0,1),
  encrypt = c(1,1,0,1),
  errors  = c(1,0,1,1)
)

d$compliance <- 100 * rowMeans(d[2:6])
print(d, row.names = FALSE)

cat("Needs improvement:", d$project[d$compliance < 80], "\n")