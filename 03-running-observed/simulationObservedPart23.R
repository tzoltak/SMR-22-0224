library(multilevInv)
conditions$corIS <- 0.3
conditions <- subset(conditions, difLambda != 0 | difTau != 0)
conditions$nItems <- 5L * conditions$nItems # 15
conditions$nNonInvItems <- 5L * conditions$nNonInvItems

set.seed(17092042)
Sys.time()
run_simulation(conditions, nIterPerCond = 40L,
               estimateMLR = FALSE, estimateBayes = FALSE,
               estimateObserved = TRUE,
               suffix = "_obsInvariant23")

results <- read.csv("multilevelNonInvarianceResults_obsInvariant23.csv")
results$iter <- results$iter + 760L
write.csv(results, "multilevelNonInvarianceResults_obsInvariant23.csv",
          row.names = FALSE, na = "")

