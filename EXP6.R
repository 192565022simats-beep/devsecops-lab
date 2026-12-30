d <- data.frame(id=paste0("V",1:8),
                file=c("login.py","db.py","api.js","db.py","ui.js","auth.py","api.js","util.py"),
                type=c("SQLi","SQLi","XSS","Secret","XSS","Auth","CSRF","Logging"),
                severity=c("Critical","High","Medium","Critical","Low","High","Medium","Low"),
                status=c("Open","Open","Fixed","Open","Open","Fixed","Open","Fixed"))
print(d, row.names=FALSE)
print(table(factor(d$severity, c("Low","Medium","High","Critical"))))
cat("Files with Critical/High:", unique(d$file[d$severity %in% c("Critical","High")]), " \n")