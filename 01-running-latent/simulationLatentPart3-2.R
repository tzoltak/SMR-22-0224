library(multilevInv)
conditions <- conditions[c(17, 18, 19, 65, 66, 67, 68, 69, 113, 114, 115, 161, 162, 163, 164, 165), ]

set.seed(NA_integer_)
Sys.time()
run_simulation(conditions, nIterPerCond = 400L,
               estimateMLR = TRUE, estimateBayes = FALSE,
               estimateObserved = FALSE, suffix = "_latent1")
