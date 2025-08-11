library(multilevInv)
conditions <- conditions[c(1, 2, 3, 4, 5, 6, 7, 8, 51, 52, 53, 54, 55, 56, 99, 100, 101, 102, 103, 104, 147, 148, 149, 150, 151, 152), ]

set.seed(NA_integer_)
Sys.time()
run_simulation(conditions, nIterPerCond = 400L,
               estimateMLR = TRUE, estimateBayes = FALSE,
               estimateObserved = FALSE, suffix = "_latent1")
