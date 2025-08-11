library(multilevInv)
conditions <- conditions[c(39, 40, 41, 42, 43, 87, 88, 89, 90, 91, 92, 93, 135, 136, 137, 138, 139, 183, 184, 185, 186, 187, 188, 189), ]

set.seed(NA_integer_)
Sys.time()
run_simulation(conditions, nIterPerCond = 400L,
               estimateMLR = TRUE, estimateBayes = FALSE,
               estimateObserved = FALSE, suffix = "_latent1")
