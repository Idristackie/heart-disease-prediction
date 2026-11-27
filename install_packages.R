packages <- c("knitr", "rmarkdown", "tidyverse", "ggplot2", "ggdendro", "rpart", "rpart.plot", "randomForest", "pROC")
missing <- setdiff(packages, rownames(installed.packages()))
if (length(missing)) install.packages(missing, repos = "https://cloud.r-project.org")
