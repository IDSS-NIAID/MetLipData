# =============================================================================
# data.R
# Documentation for all bundled datasets.
# Users access help pages via e.g. ?metabolomics_data_1
# =============================================================================

#' Peak area data — Dataset 1
#'
#' Targeted LC-MS/MS metabolomics peak area data from a cell-based experiment
#' measuring 157 metabolites across 185 samples. Rows are samples identified
#' by \code{Unique_ID}; columns are metabolite peak areas (numeric). Join with
#' \code{\link{meta_data_1}} on \code{Unique_ID} to add sample metadata.
#'
#' @format A data frame with 185 rows and 158 columns. The first column is
#'   \code{Unique_ID} (character), a sample identifier that links to
#'   \code{meta_data_1}. The remaining 157 columns are numeric LC-MS/MS peak
#'   area values, one per measured metabolite (e.g. Alanine, Arginine,
#'   Glutamate). Units are instrument peak area counts (not normalised).
#' @source \url{https://doi.org/10.6084/m9.figshare.30418408}
#' @seealso \code{\link{meta_data_1}}, \code{\link{metabolomics_ontology}}
#' @examples
#' head(metabolomics_data_1)
#' dim(metabolomics_data_1)
#'
#' # Join with sample metadata
#' library(dplyr)
#' metabolomics_data_1 |>
#'   left_join(meta_data_1, by = "Unique_ID")
"metabolomics_data_1"


#' Peak area data — Dataset 2
#'
#' Targeted LC-MS/MS metabolomics peak area data from a second experiment
#' measuring 158 metabolites across 40 samples. Rows are samples identified
#' by \code{Unique_ID}; columns are metabolite peak areas (numeric). Join with
#' \code{\link{meta_data_2}} on \code{Unique_ID} to add sample metadata.
#'
#' @format A data frame with 40 rows and 159 columns. The first column is
#'   \code{Unique_ID} (character), a sample identifier that links to
#'   \code{meta_data_2}. The remaining 158 columns are numeric LC-MS/MS peak
#'   area values, one per measured metabolite (e.g. Threonine, Citrate,
#'   Glutamate). Units are instrument peak area counts (not normalised).
#' @source \url{https://doi.org/10.6084/m9.figshare.30418408}
#' @seealso \code{\link{meta_data_2}}, \code{\link{metabolomics_ontology}}
#' @examples
#' head(metabolomics_data_2)
#' dim(metabolomics_data_2)
#'
#' # Join with sample metadata
#' library(dplyr)
#' metabolomics_data_2 |>
#'   left_join(meta_data_2, by = "Unique_ID")
"metabolomics_data_2"


#' Sample metadata — Dataset 1
#'
#' Experimental metadata for the 185 samples in \code{\link{metabolomics_data_1}}.
#' Join to the peak area data on \code{Unique_ID}.
#'
#' @format A data frame with 185 rows and 5 columns:
#' \describe{
#'   \item{Unique_ID}{Character. Sample identifier. Links to
#'     \code{metabolomics_data_1}.}
#'   \item{Replicate}{Numeric. Replicate number (1–5).}
#'   \item{Treatment}{Character. Treatment condition applied to the sample
#'     (e.g. \code{"Untreated"}).}
#'   \item{Time_Point}{Character. Time point of sample collection
#'     (e.g. \code{"0hr"}, \code{"01hr"}).}
#'   \item{Genotype}{Character. Cell genotype
#'     (e.g. \code{"U937"}, \code{"GSDMD -/-"}, \code{"ASC -/-"}).}
#' }
#' @source \url{https://doi.org/10.6084/m9.figshare.30418408}
#' @seealso \code{\link{metabolomics_data_1}}
#' @examples
#' head(meta_data_1)
#'
#' # How many samples per genotype?
#' table(meta_data_1$Genotype)
#'
#' # How many samples per treatment and time point?
#' table(meta_data_1$Treatment, meta_data_1$Time_Point)
"meta_data_1"


#' Sample metadata — Dataset 2
#'
#' Experimental metadata for the 40 samples in \code{\link{metabolomics_data_2}}.
#' Join to the peak area data on \code{Unique_ID}. Note: \code{Time_Point} is
#' \code{NA} for Untreated samples in this dataset.
#'
#' @format A data frame with 40 rows and 4 columns:
#' \describe{
#'   \item{Unique_ID}{Character. Sample identifier. Links to
#'     \code{metabolomics_data_2}.}
#'   \item{Replicate}{Numeric. Replicate number (1–5).}
#'   \item{Treatment}{Character. Treatment condition applied to the sample
#'     (e.g. \code{"KLA_Priming"}, \code{"Untreated"}).}
#'   \item{Time_Point}{Character. Time point of sample collection
#'     (e.g. \code{"0min"}, \code{"20min"}). \code{NA} for Untreated samples.}
#' }
#' @source \url{https://doi.org/10.6084/m9.figshare.30418408}
#' @seealso \code{\link{metabolomics_data_2}}
#' @examples
#' head(meta_data_2)
#'
#' # Check time points per treatment
#' table(meta_data_2$Treatment, meta_data_2$Time_Point, useNA = "ifany")
"meta_data_2"


#' Metabolite ontology classifications
#'
#' A lookup table mapping compound names to biochemical pathway classifications
#' and display ordering indices. Compatible with both
#' \code{\link{metabolomics_data_1}} and \code{\link{metabolomics_data_2}}.
#'
#' @format A data frame with 243 rows and 6 columns:
#' \describe{
#'   \item{Full_Compound_Name}{Character. Full compound name.}
#'   \item{Abrev_Compound_Name}{Character. Abbreviated compound name as it
#'     appears in the column headers of the metabolomics data frames.}
#'   \item{Ontology_Classification_1}{Character. Primary biochemical pathway
#'     classification (e.g. \code{"AA"} for amino acids).}
#'   \item{Ontology_Classification_2}{Character. Secondary biochemical pathway
#'     classification.}
#'   \item{Index_order_1}{Numeric. Suggested display order for Dataset 1.}
#'   \item{Index_order_2}{Numeric. Suggested display order for Dataset 2.}
#' }
#' @source \url{https://doi.org/10.6084/m9.figshare.30418408}
#' @seealso \code{\link{metabolomics_data_1}}, \code{\link{metabolomics_data_2}}
#' @examples
#' head(metabolomics_ontology)
#'
#' # What pathway classes are represented?
#' unique(metabolomics_ontology$Ontology_Classification_1)
#'
#' # How many compounds per class?
#' table(metabolomics_ontology$Ontology_Classification_1)
"metabolomics_ontology"
