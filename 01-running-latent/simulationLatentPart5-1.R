library(multilevInv)
conditions <- conditions[c(27, 28, 29, 30, 31, 32, 75, 76, 77, 78, 79, 80, 123, 124, 125, 126, 127, 128, 171, 172, 173, 174, 175, 176), ]

set.seed(NA_integer_)
Sys.time()
run_simulation(conditions, nIterPerCond = 400L,
               estimateMLR = TRUE, estimateBayes = FALSE,
               estimateObserved = FALSE, suffix = "_latent1")
