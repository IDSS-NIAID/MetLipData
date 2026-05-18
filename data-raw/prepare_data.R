
# required libraries
library(readr)
library(usethis)

# the data files will be extracted from fig share
base_url <- "https://ndownloader.figshare.com/files/"

# this chunk refers to the pyroptosis metabolomics data set with Clinton and Iian

metabolomics_data_1   <- read_csv(paste0(base_url, "58960249"),
                                  show_col_types = FALSE)

metabolomics_data_2   <- read_csv(paste0(base_url, "58960252"),
                                  show_col_types = FALSE)

meta_data_1           <- read_csv(paste0(base_url, "58960258"),
                                  show_col_types = FALSE)

meta_data_2           <- read_csv(paste0(base_url, "58960261"),
                                  show_col_types = FALSE)

metabolomics_ontology <- read_csv(paste0(base_url, "58960264"),
                                  show_col_types = FALSE)


usethis::use_data(
  metabolomics_data_1,
  metabolomics_data_2,
  meta_data_1,
  meta_data_2,
  metabolomics_ontology,
  compress  = "xz",
  overwrite = TRUE
)
