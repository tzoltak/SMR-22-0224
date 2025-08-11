library(multilevInv)
conditions <- conditions[c(44, 45, 46, 47, 48, 49, 50, 94, 95, 96, 97, 98, 140, 141, 142, 143, 144, 145, 146, 190, 191, 192, 193, 194), ]

set.seed(NA_integer_)
Sys.time()
run_simulation(conditions, nIterPerCond = 400L,
               estimateMLR = TRUE, estimateBayes = FALSE,
               estimateObserved = FALSE, suffix = "_latent1")
