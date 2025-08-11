library(multilevInv)
conditions <- conditions[c(15, 16, 17, 18, 19, 63, 64, 65, 66, 67, 68, 69, 111, 112, 113, 114, 115, 159, 160, 161, 162, 163, 164, 165), ]

set.seed(NA_integer_)
Sys.time()
run_simulation(conditions, nIterPerCond = 400L,
               estimateMLR = TRUE, estimateBayes = FALSE,
               estimateObserved = FALSE, suffix = "_latent1")
