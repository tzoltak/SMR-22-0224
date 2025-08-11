library(multilevInv)
conditions$corIS <- 0.3
conditions <- subset(conditions, difLambda != 0 | difTau != 0)
conditions$nItems <- 5L * conditions$nItems # 15
conditions$nNonInvItems <- 5L * conditions$nNonInvItems

set.seed(17092028)
Sys.time()
run_simulation(conditions, nIterPerCond = 40L,
               estimateMLR = FALSE, estimateBayes = FALSE,
               estimateObserved = TRUE,
               suffix = "_obsInvariant9")

results <- read.csv("multilevelNonInvarianceResults_obsInvariant9.csv")
results$iter <- results$iter + 200L
write.csv(results, "multilevelNonInvarianceResults_obsInvariant9.csv",
          row.names = FALSE, na = "")
