
# required libraries
library(readr)
library(usethis)
library(tidyverse)

# specify the fig share link
base_url <- "https://ndownloader.figshare.com/files/"


# this chunk refers to the pyroptosis metabolomics data set with Clinton and Iian

inflammasomeU937 <- read_csv(paste0(base_url, "58960249"), show_col_types = FALSE) %>%
  pivot_longer(2:ncol(.), names_to = "Metabolite", values_to = "Value") %>%
  pivot_wider(names_from = Unique_ID, values_from = Value)

metabolomics_data_2 <- read_csv(paste0(base_url, "58960252"), show_col_types = FALSE)

inflammasomeU937_meta_data <- read_csv(paste0(base_url, "58960258"), show_col_types = FALSE)

meta_data_2 <- read_csv(paste0(base_url, "58960261"), show_col_types = FALSE)

metabolomics_ontology <- read_csv(paste0(base_url, "58960264"), show_col_types = FALSE) %>%
  rename(Metabolite = Full_Compound_Name, Pathway = Ontology_Classification_1) %>%
  select(Metabolite, Pathway, Index_order_1, Index_order_2)


usethis::use_data(
  inflammasomeU937,
  metabolomics_data_2,
  inflammasomeU937_meta_data,
  meta_data_2,
  metabolomics_ontology,
  compress  = "xz",
  overwrite = TRUE
)
