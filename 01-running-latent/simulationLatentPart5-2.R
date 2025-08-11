library(multilevInv)
conditions <- conditions[c(29, 30, 31, 32, 77, 78, 79, 80, 125, 126, 127, 128, 173, 174, 175, 176), ]

set.seed(NA_integer_)
Sys.time()
run_simulation(conditions, nIterPerCond = 400L,
               estimateMLR = TRUE, estimateBayes = FALSE,
               estimateObserved = FALSE, suffix = "_latent1")
