# Sales Summary: An R Data Analysis Project

> **AI Assistance Declaration:** I used Claude (Anthropic, Claude Opus 5.5, via Claude Code, 3 Dec 2026) for drafting the README structure and Markdown formatting. Prompts used: see [AI Assistance Disclosure](#ai-assistance-disclosure). I verified outputs using GitHub's Markdown preview and by running the code myself. All final calculations are done by myself. I am responsible for the accuracy and originality of this work.

A small, reproducible R project that reads a synthetic sales dataset, calculates revenue for each order, and summarises sales by product as a table and a bar chart.

## Table of Contents

- [Overview](#overview)
- [Project Structure](#project-structure)
- [Requirements](#requirements)
- [Installation](#installation)
- [Usage](#usage)
- [Example Code](#example-code)
- [Outputs](#outputs)
- [Data](#data)
- [License](#license)
- [AI Assistance Disclosure](#ai-assistance-disclosure)

## Overview

This project shows a simple, well-documented analysis workflow in R:

1. **Read** order data from a CSV file.
2. **Calculate** revenue (`Quantity × Price`) for each order.
3. **Summarise** orders, units and revenue by product with `dplyr`.
4. **Visualise** total revenue by product with `ggplot2`.

## Project Structure

```text
markdown-buddy-nagapraveenauppari/
├── README.md            # Project documentation (this file)
├── Reflection.md        # Answers to the reflection questions
├── sales_summary.R      # Main analysis script
├── sales_summary.Rmd    # R Markdown documentation of the script
├── data/
│   └── sales_data.csv   # Synthetic input data
└── output/              # Created automatically when the script runs
```

## Requirements

- R version 4.2 or later
- RStudio or Posit Cloud (recommended)
- R packages: `dplyr`, `ggplot2`, `rmarkdown`, `knitr`

## Installation

1. Clone the repository:

   ```bash
   git clone https://github.com/Nagapraveena2026/markdown-buddy-nagapraveenauppari.git
   cd markdown-buddy-nagapraveenauppari
   ```

2. Install the required packages in R:

   ```r
   install.packages(c("dplyr", "ggplot2", "rmarkdown", "knitr"))
   ```

## Usage

Open the project folder in RStudio and run:

```r
source("sales_summary.R")
```

Or run it from a terminal in the project folder:

```bash
Rscript sales_summary.R
```

To rebuild the HTML documentation, open `sales_summary.Rmd` and click **Knit**.

## Example Code

The core of the analysis is a short `dplyr` pipeline:

```r
library(dplyr)

sales <- read.csv("data/sales_data.csv")

product_summary <- sales %>%
  mutate(Revenue = Quantity * Price) %>%
  group_by(Product) %>%
  summarise(
    Orders        = n(),
    Total_Revenue = round(sum(Revenue), 2),
    .groups = "drop"
  ) %>%
  arrange(desc(Total_Revenue))

print(product_summary)
```

## Outputs

| File | Description |
|------|-------------|
| `output/product_summary.csv` | Orders, total units, total revenue and average price for each product |
| `output/revenue_by_product.png` | Horizontal bar chart of total revenue by product |

## Data

`data/sales_data.csv` is a **synthetic** dataset created for learning purposes. It contains no real or personal data.

| Column | Description |
|--------|-------------|
| `OrderID` | Unique order number |
| `Product` | Product name |
| `Quantity` | Units ordered |
| `Price` | Price per unit ($) |
| `Customer` | Customer first name (fictional) |

## License

This project is released under the [MIT License](https://opensource.org/licenses/MIT).

## AI Assistance Disclosure

- **AI tool used:** Claude (Anthropic), model Claude Opus 5.5, accessed through Claude Code on 3 December 2026.
- **Main prompts:**
  1. "Explain what sections a good GitHub README for an R data analysis project should include."
  2. "Here's a summary of my R project: [summary]. Generate a professional README.md file using Markdown."
  3. "Add sections for Installation, Example Code, and License. Keep tone concise and professional."
  4. "Review the Markdown for syntax errors and suggest 2 improvements for clarity."
- **Changes made after review:**
  - Added a Table of Contents and a Project Structure tree for easier navigation.
  - Added an Outputs table so readers know what files the script creates.
  - Replaced generic placeholder text with the real file names and columns of this project.
  - Checked every header, list and code block in GitHub's preview and fixed any that did not render.
