library(multilevInv)
conditions <- conditions[c(9, 10, 11, 12, 13, 14, 57, 58, 59, 60, 61, 62, 105, 106, 107, 108, 109, 110, 153, 154, 155, 156, 157, 158), ]

set.seed(NA_integer_)
Sys.time()
run_simulation(conditions, nIterPerCond = 400L,
               estimateMLR = TRUE, estimateBayes = FALSE,
               estimateObserved = FALSE, suffix = "_latent1")
