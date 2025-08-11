library(dplyr)

files <- list.files(pattern = "^multilevelNonInvarianceResults_latent[[:digit:]]-[[:digit:]]\\.csv")
results <- setNames(files, files) %>%
  lapply(read.csv) %>%
  bind_rows(.id = "file") %>%
  filter(!is.na(ife1_mlr_pe) | !(mlr_errors %in% c(NA_character_, "")) |
           !(mlr_warnings %in% c(NA_character_, ""))) %>%
  mutate(converged = mlr_errors %in% c("", NA_character_) &
           mlr_warnings %in% c("", NA_character_)) %>%
  mutate(invariance = case_when(difLambda == 0 & difTau == 0 ~ "scalar",
                                difLambda == 0 & difTau != 0 ~ "metric",
                                TRUE ~ "configural"),
         nonInvEffectSize = difTau,
         across(ends_with("_mlr_pe"),
                ~ifelse(mlr_warnings == "Estimates of some parameters were to large to be written in Mplus output file.",
                        NA, .))) %>%
  group_by(nNonInvItems, pctGroupsAffected, nonInv, invariance,
           nonInvEffectSize, m) %>%
  mutate(additional = sub("^.*-([[:digit:]])\\.csv$", "\\1", file) == "3",
         iter = ifelse(additional,
                       iter + max(iter[!additional]),
                       iter)) %>%
  ungroup() %>%
  select(-additional)

write.csv(results,
          "../02-results-latent/multilevelNonInvarianceResults_latent.csv",
          row.names = FALSE)
