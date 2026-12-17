################################################################################
# Script Name: data_cleaning.R
# Author: <your name>
# GitHub: <your-gh-username>
# Date Created:
#
# Purpose: This script <description of what the script does>
#
#
#                       IMPORTANT
# Do not overwrite any data files. Raw files should always remain raw and
# untouched and ideally physically separate from the raw file in order to 
# reduce confusion.
# 
# If you need to clean your data, edit data_cleaning.R that you see inside
# pages/project/src/data/ (and any additional cleaning files) needed to clean 
# or prepare your data. Then save/write the cleaned file as an .Rds file in 
# to the cleaned data directory, pages/project/src/data/cleaned, using here() 
# to build the file path. Appending a _cleaned suffix also clarifies the 
# nature of the file. After you have saved your cleaned file version, ensure 
# that you read in the cleaned version instead of the raw file. A simple read
# line makes this process apparent. 
#
# If you do not need to clean your data, remove the source() call to the 
# cleaning script: pages/project/src/data/data_cleaning.R, and then delete it
# if you are sure that you do not need it.
#
################################################################################
# Load necessary libraries/source any functions
library(dplyr)
library(here)

############################################################

# read raw data with {here} for path management
park_raw <- readRDS(
  here(
    "pages",
    "project",
    "data",
    "1980_2025_park_visits_irma_nps_gov.Rds"
  )
)

# look at data structure
glimpse(park_raw)

############################################################

# clean data

park_cleaned <-
  park_raw |>
  select(
    year,
    month,
    park,
    unit_code,
    park_type,
    region,
    state,
    recreation_visits,
    non_recreation_visits,
    recreation_hours,
    non_recreation_hours
  )

############################################################

# save cleaned data as .Rds file with {here} for path management

saveRDS(
  object = park_cleaned,
  file = here(
    "pages",
    "project",
    "data",
    "cleaned",
    "nps_visits_clean.Rds"
  )
)

############################################################

# End of script
