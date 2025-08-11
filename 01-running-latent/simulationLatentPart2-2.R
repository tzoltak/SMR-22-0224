library(multilevInv)
conditions <- conditions[c(11, 12, 13, 14, 59, 60, 61, 62, 107, 108, 109, 110, 155, 156, 157, 158), ]

set.seed(NA_integer_)
Sys.time()
run_simulation(conditions, nIterPerCond = 400L,
               estimateMLR = TRUE, estimateBayes = FALSE,
               estimateObserved = FALSE, suffix = "_latent1")
