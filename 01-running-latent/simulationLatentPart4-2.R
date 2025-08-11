library(multilevInv)
conditions <- conditions[c(23, 24, 25, 26, 72, 73, 74, 118, 119, 120, 121, 122, 168, 169, 170), ]

set.seed(NA_integer_)
Sys.time()
run_simulation(conditions, nIterPerCond = 400L,
               estimateMLR = TRUE, estimateBayes = FALSE,
               estimateObserved = FALSE, suffix = "_latent1")
