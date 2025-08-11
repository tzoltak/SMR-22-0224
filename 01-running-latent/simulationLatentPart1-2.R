library(multilevInv)
conditions <- conditions[c(5, 6, 7, 8, 52, 53, 54, 55, 56, 101, 102, 103, 104, 148, 149, 150, 151, 152), ]

set.seed(NA_integer_)
Sys.time()
run_simulation(conditions, nIterPerCond = 400L,
               estimateMLR = TRUE, estimateBayes = FALSE,
               estimateObserved = FALSE, suffix = "_latent1")
