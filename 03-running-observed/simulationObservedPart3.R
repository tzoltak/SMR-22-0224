library(multilevInv)
conditions$corIS <- 0.3
conditions <- subset(conditions, difLambda == 0 & difTau == 0)
conditions <- as.data.frame(lapply(conditions, rep, times = 5L))
conditions$nItems <- rep(c(3L, 5L, 10L, 15L, 20L), each = 2L)

set.seed(12092025)
Sys.time()
run_simulation(conditions, nIterPerCond = 250L,
               estimateMLR = FALSE, estimateBayes = FALSE,
               estimateObserved = TRUE,
               suffix = "_obsInvariant3")
results <- read.csv("multilevelNonInvarianceResults_obsInvariant3.csv")
results$iter <- results$iter + 750L
write.csv(results, "multilevelNonInvarianceResults_obsInvariant3.csv",
          row.names = FALSE, na = "")
