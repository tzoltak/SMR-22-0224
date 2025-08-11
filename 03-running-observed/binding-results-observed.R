library(dplyr)

files <- list.files(pattern = "Results_obsInvariant[[:digit:]]+\\.csv$")
results <- bind_rows(lapply(files, read.csv)) %>%
  filter(!is.na(iter),
         !is.na(ife1_obs_pe)) %>%
  group_by(nNonInvItems, pctGroupsAffected, difLambda, difTau, nonInv, m,
           nItems) %>%
  mutate(iter = seq_len(n())) %>%
  ungroup()
write.csv(results,
          "../04-results-observed/multilevelNonInvarianceResults_obsInvariant-noninvariant.csv",
          row.names = FALSE, na = "")
write.csv(results %>%
            filter(pctGroupsAffected == 0),
          "../04-results-observed/multilevelNonInvarianceResults_obsInvariant-invariant.csv",
          row.names = FALSE, na = "")
