# titanic_api.R

library(plumber)
library(ggplot2)
library(dplyr)
library(readr)

#* @apiTitle Titanic Survival Analysis API
#* @apiDescription API to generate visualizations for Titanic dataset analysis.

#* Load and clean data, then generate a Heatmap of Survival by Ticket Class
#* @serializer png
#* @get /plot_survival_heatmap
function() {
  # 1. Load the Titanic dataset
  # Using the specific example dataset from the assignment
  url <- "https://raw.githubusercontent.com/datasciencedojo/datasets/master/titanic.csv"
  titanic_data <- read_csv(url, show_col_types = FALSE)

  # 2. Clean the data using dplyr
  clean_data <- titanic_data %>%
    # Select relevant columns
    select(Pclass, Survived) %>%
    # Convert to factors for better plotting
    mutate(
      Pclass = factor(Pclass, levels = c(1, 2, 3), labels = c("1st Class", "2nd Class", "3rd Class")),
      Survived = factor(Survived, levels = c(0, 1), labels = c("Died", "Survived"))
    ) %>%
    # Calculate counts and percentages for the heatmap
    group_by(Pclass, Survived) %>%
    summarise(Count = n(), .groups = 'drop') %>%
    group_by(Pclass) %>%
    mutate(Percentage = Count / sum(Count))

  # 3. Create visualization using ggplot2 (Heatmap style)
  # Answering: "Is there a difference in survival based on Ticket Class?"
  p <- ggplot(clean_data, aes(x = Pclass, y = Survived, fill = Percentage)) +
    geom_tile(color = "white", lwd = 1.5, linetype = 1) +
    geom_text(aes(label = paste0(scales::percent(Percentage, accuracy = 1), "\n(", Count, " pass.)")), 
              color = ifelse(clean_data$Percentage > 0.5, "white", "black"), size = 6, fontface = "bold") +
    scale_fill_gradient(low = "#e74c3c", high = "#2ecc71", labels = scales::percent) +
    labs(
      title = "Survival Analysis: Ticket Class vs. Outcome",
      subtitle = "Green indicates higher survival rate. Red indicates higher death rate.",
      x = "Ticket Class",
      y = NULL,
      fill = "Rate"
    ) +
    theme_minimal(base_size = 14) +
    theme(
      panel.grid = element_blank(),
      plot.title = element_text(face = "bold", size = 18, hjust = 0.5),
      plot.subtitle = element_text(size = 12, hjust = 0.5, color = "gray40"),
      axis.text = element_text(face = "bold", size = 12),
      legend.position = "right"
    )

  print(p)
}

#* @get /
function() {
  "Welcome to the Titanic Analysis API! Go to /plot_survival_heatmap to see the visualization."
}
