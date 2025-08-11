library(multilevInv)
conditions$corIS <- 0.3
conditions <- subset(conditions, difLambda == 0 & difTau == 0)
conditions <- as.data.frame(lapply(conditions, rep, times = 5L))
conditions$nItems <- rep(c(3L, 5L, 10L, 15L, 20L), each = 2L)

set.seed(12092023)
Sys.time()
run_simulation(conditions, nIterPerCond = 500L,
               estimateMLR = FALSE, estimateBayes = FALSE,
               estimateObserved = TRUE,
               suffix = "_obsInvariant1")
data <- do.call(rbind,
                lapply(list.files(pattern = "^multilevelNonInvarianceResults_obsInvariant[123]\\.csv$"),
                       read.csv))
write.csv(data, "multilevelNonInvarianceResults_obsInvariant-invariant.csv",
          row.names = FALSE, na = "")
