library(multilevInv)
conditions <- conditions[c(46, 47, 48, 49, 50, 96, 97, 98, 142, 143, 144, 145, 146, 192, 193, 194), ]

set.seed(NA_integer_)
Sys.time()
run_simulation(conditions, nIterPerCond = 50L,
               estimateMLR = TRUE, estimateBayes = FALSE,
               estimateObserved = FALSE, suffix = "_latent8-3")
