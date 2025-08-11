# SMR-22-0224

Data and code for the paper "Challenges in Multilevel Modeling: Cross-Group Measurement Noninvariance and Measurement Errors. A Monte Carlo Simulation Study" by Artur Pokropek, Tomasz Żółtak, Eldad Davidov, Bart Meuleman and Peter Schmidt.

To run the simulation one needs to have the following software:

-   [R environment for statistical computing](https://cran.r-project.org/), version 4.0.0 or higher, with packages:

    -   [multilevInv](https://github.com/tzoltak/multilevInv),
    -   [tidyr](https://cran.r-project.org/web/packages/tidyr),
    -   [dplyr](https://cran.r-project.org/web/packages/dplyr),
    -   [ggplot2](https://cran.r-project.org/web/packages/ggplot2),
    -   [patchwork](https://cran.r-project.org/web/packages/patchwork),
    -   [DT](https://cran.r-project.org/web/packages/DT);

-   [Mplus latent variable modeling program](https://statmodel.com/) Version 8.0 or higher.

Repository structure:

-   01-running-latent: syntaxes used to run multilevel SEM simulation, raw results and sript to bind the results,
-   02-results-latent: syntaxes for analyzing the results from the multilevel SEM simulation,
-   03-running-observed: syntaxes used to run observed scores regression simulation, raw results and sript to bind the results,
-   04-results-observed: syntaxes for analyzing the results from the observed scores regression simulation.
