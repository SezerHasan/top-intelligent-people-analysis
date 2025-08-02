# Top Intelligent People - Exploratory Data Analysis

This project contains a comprehensive Exploratory Data Analysis (EDA) of a dataset featuring 5,000 top intelligent people from various fields, countries, and time periods.

## Project Structure

```
Top_Intelligent People/
├── data/
│   └── top_intelligent.csv          # Main dataset
├── eda_top_intelligent_people.R     # R script for EDA
├── EDA_Summary_Report.md            # Comprehensive analysis report
├── README.md                        # This file
└── Generated Plots/
    ├── iq_distribution.png          # IQ distribution histogram
    ├── gender_distribution.png      # Gender distribution
    ├── field_distribution.png       # Top fields of expertise
    ├── country_distribution.png     # Top countries
    ├── birth_year_distribution.png  # Birth year distribution
    └── iq_vs_birth_year.png        # IQ vs Birth Year scatter plot
```

## Dataset Overview

The dataset contains information about 5,000 highly intelligent individuals with the following variables:

- **Name**: Individual's name
- **Country**: Country of origin/association
- **Field of Expertise**: Primary field of work
- **IQ**: Intelligence Quotient score
- **Achievements**: Notable achievements
- **Birth Year**: Year of birth
- **Gender**: Male or Female
- **Notable Works**: Famous works or discoveries
- **Awards**: Recognition received
- **Education**: Educational background
- **Influence**: Areas of influence

## Key Findings

### Intelligence Distribution
- **Mean IQ**: 164.77
- **Range**: 130-200
- **85.5%** of individuals have IQ scores of 140 or above

### Gender Balance
- **Female**: 49.9%
- **Male**: 50.1%
- Virtually identical IQ distributions between genders

### Top Fields
1. **Physics**: 44.3% of individuals
2. **Mathematics**: 19.8%
3. **Astronomy**: 10.6%
4. **Chemistry**: 10.2%

### Top Countries
1. **United Kingdom**: 44.7%
2. **United States**: 19.7%
3. **Italy**: 15.7%

## How to Run the Analysis

### Prerequisites
- R (version 4.0 or higher)
- Required R packages (automatically installed by the script):
  - tidyverse
  - ggplot2
  - dplyr
  - readr
  - scales
  - corrplot
  - gridExtra
  - viridis
  - knitr
  - DT

### Running the EDA
```bash
# Navigate to the project directory
cd "Top_Intelligent People"

# Run the EDA script
Rscript eda_top_intelligent_people.R
```

### Output
The script will generate:
1. **Console output**: Detailed statistical analysis and insights
2. **PNG plots**: 6 visualization files
3. **PDF plots**: Additional R-generated plots

## Analysis Components

The EDA includes:

1. **Data Overview**: Basic statistics and structure
2. **Data Cleaning**: Handling missing values and outliers
3. **Univariate Analysis**: Distribution of each variable
4. **Bivariate Analysis**: Relationships between variables
5. **Multivariate Analysis**: Complex interactions
6. **Statistical Testing**: Correlations and significance tests
7. **Visualizations**: Charts and graphs
8. **Key Insights**: Summary of findings

## Key Insights

1. **Remarkable gender balance** in representation and intelligence
2. **Strong concentration** in physics and mathematics
3. **UK dominance** in scientific leadership
4. **Chemistry** has the highest average IQ among major fields
5. **Nobel Prize winners** have the highest average IQ
6. **Self-taught individuals** achieve similar intelligence levels

## Limitations

- Dataset focuses on 20th century only
- Western country dominance
- Strong bias toward physical sciences
- May not represent global intelligence distribution

## Files Description

- **`eda_top_intelligent_people.R`**: Complete R script for the analysis
- **`EDA_Summary_Report.md`**: Detailed written report with all findings
- **`top_intelligent.csv`**: Original dataset
- **PNG files**: Generated visualizations

## Contact

For questions or suggestions about this analysis, please refer to the comprehensive report in `EDA_Summary_Report.md`.

---

*Analysis completed using R with tidyverse and ggplot2 packages* 