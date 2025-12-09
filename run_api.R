# run_api.R

# This script installs necessary packages (if missing) and runs the API.

# 1. Install packages if they are not already installed
required_packages <- c("plumber", "ggplot2", "dplyr", "readr", "scales")
new_packages <- required_packages[!(required_packages %in% installed.packages()[,"Package"])]

if(length(new_packages)) {
  # Create a local library directory if it doesn't exist
  local_lib <- file.path(getwd(), "r_libs")
  if (!dir.exists(local_lib)) dir.create(local_lib)
  
  # Add to library path
  .libPaths(c(local_lib, .libPaths()))
  
  message("Installing packages to local folder: ", local_lib)
  install.packages(new_packages, lib = local_lib, repos = "https://cloud.r-project.org")
} else {
  # Ensure we check local lib if it exists
  local_lib <- file.path(getwd(), "r_libs")
  if (dir.exists(local_lib)) .libPaths(c(local_lib, .libPaths()))
}

# 2. Run the Plumber API
library(plumber)

# Load the API definition from titanic_api.R
r <- plumb("titanic_api.R")

# Run the API on port 8000
cat("Starting Titanic API on http://127.0.0.1:8000\n")
cat("View the plot at: http://127.0.0.1:8000/plot_survival_heatmap\n")
r$run(port = 8000)
