# =============================================================================
# AI Assistance Declaration: I used Claude (Anthropic, Claude Opus 5.5, via
# Claude Code, 3 Dec 2026) for drafting the README structure, Markdown
# formatting and code-block layout. Prompts used: see Appendix in
# NagaPraveenaUppari_BDA400_A01 document. I verified outputs using GitHub Markdown
# preview, knitting the .Rmd in RStudio and running this script myself.
# All final calculations are done by myself. I am responsible for the
# accuracy and originality of this work.
# =============================================================================
#
# Script : sales_summary.R
# Purpose: Summarise a small synthetic sales dataset by product.
# Input  : data/sales_data.csv  (OrderID, Product, Quantity, Price, Customer)
# Output : output/product_summary.csv   - one row per product
#          output/revenue_by_product.png - bar chart of total revenue
# Run    : open the project folder in RStudio and run source("sales_summary.R")
#          or, from a terminal in the project folder: Rscript sales_summary.R
# -----------------------------------------------------------------------------

# ---- 1. Load packages --------------------------------------------------------
library(dplyr)    # data manipulation (mutate, group_by, summarise)
library(ggplot2)  # plotting

# ---- 2. Settings -------------------------------------------------------------
input_file <- "data/sales_data.csv"
output_dir <- "output"

# ---- 3. Read the data --------------------------------------------------------
if (!file.exists(input_file)) {
  stop("Input file not found: ", input_file,
       ". Run this script from the project root folder.")
}
sales <- read.csv(input_file, stringsAsFactors = FALSE)

# ---- 4. Add a revenue column (Quantity x Price) -------------------------------
sales <- sales %>%
  mutate(Revenue = Quantity * Price)

# ---- 5. Summarise by product -------------------------------------------------
product_summary <- sales %>%
  group_by(Product) %>%
  summarise(
    Orders        = n(),
    Total_Units   = sum(Quantity),
    Total_Revenue = round(sum(Revenue), 2),
    Avg_Price     = round(mean(Price), 2),
    .groups = "drop"
  ) %>%
  arrange(desc(Total_Revenue))

print(product_summary)

# ---- 6. Save the summary table -----------------------------------------------
dir.create(output_dir, showWarnings = FALSE)
write.csv(product_summary,
          file.path(output_dir, "product_summary.csv"),
          row.names = FALSE)

# ---- 7. Plot total revenue by product ----------------------------------------
revenue_plot <- ggplot(product_summary,
                       aes(x = reorder(Product, Total_Revenue),
                           y = Total_Revenue)) +
  geom_col(fill = "steelblue") +
  coord_flip() +
  labs(title = "Total Revenue by Product",
       x = "Product",
       y = "Revenue ($)") +
  theme_minimal()

ggsave(file.path(output_dir, "revenue_by_product.png"),
       revenue_plot, width = 6, height = 4, dpi = 150)

message("Done. Results saved in the '", output_dir, "' folder.")
