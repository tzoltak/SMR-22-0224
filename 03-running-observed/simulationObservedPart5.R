library(multilevInv)
conditions$corIS <- 0.3
conditions <- subset(conditions, difLambda != 0 | difTau != 0)
conditions$nItems <- 5L * conditions$nItems # 15
conditions$nNonInvItems <- 5L * conditions$nNonInvItems

set.seed(17092024)
Sys.time()
run_simulation(conditions, nIterPerCond = 40L,
               estimateMLR = FALSE, estimateBayes = FALSE,
               estimateObserved = TRUE,
               suffix = "_obsInvariant5")

results <- read.csv("multilevelNonInvarianceResults_obsInvariant5.csv")
results$iter <- results$iter + 40L
write.csv(results, "multilevelNonInvarianceResults_obsInvariant5.csv",
          row.names = FALSE, na = "")
