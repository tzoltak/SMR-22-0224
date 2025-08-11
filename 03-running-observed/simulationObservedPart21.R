library(multilevInv)
conditions$corIS <- 0.3
conditions <- subset(conditions, difLambda != 0 | difTau != 0)
conditions$nItems <- 5L * conditions$nItems # 15
conditions$nNonInvItems <- 5L * conditions$nNonInvItems

set.seed(17092040)
Sys.time()
run_simulation(conditions, nIterPerCond = 40L,
               estimateMLR = FALSE, estimateBayes = FALSE,
               estimateObserved = TRUE,
               suffix = "_obsInvariant21")

results <- read.csv("multilevelNonInvarianceResults_obsInvariant21.csv")
results$iter <- results$iter + 680L
write.csv(results, "multilevelNonInvarianceResults_obsInvariant21.csv",
          row.names = FALSE, na = "")

