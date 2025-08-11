library(multilevInv)
conditions <- conditions[c(35, 36, 37, 38, 83, 84, 85, 86, 131, 132, 133, 134, 179, 180, 181, 182), ]

set.seed(NA_integer_)
Sys.time()
run_simulation(conditions, nIterPerCond = 400L,
               estimateMLR = TRUE, estimateBayes = FALSE,
               estimateObserved = FALSE, suffix = "_latent1")
