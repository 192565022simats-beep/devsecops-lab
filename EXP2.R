d <- data.frame(
  project  = rep(c("P1","P2","P3","P4"), each = 2),
  stage    = rep(c("Design","Development"), 4),
  checks   = c(3,5,0,2,0,0,4,6),
  detected = c(4,9,0,3,0,0,5,8),
  fixed    = c(4,7,0,2,0,0,5,6)
)
print(d, row.names = FALSE)

early <- subset(d, stage %in% c("Design","Development"))
s <- tapply(early$checks, early$project, sum)

cat("Projects with early security checks:", names(s)[s > 0],
    "\nPercentage:", 100 * mean(s > 0), "%\n")