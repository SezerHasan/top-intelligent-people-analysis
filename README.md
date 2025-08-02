# 🧠 Top Intelligent People - Exploratory Data Analysis

[![R](https://img.shields.io/badge/R-4.4.1-blue.svg)](https://www.r-project.org/)
[![tidyverse](https://img.shields.io/badge/tidyverse-2.0.0-orange.svg)](https://www.tidyverse.org/)
[![ggplot2](https://img.shields.io/badge/ggplot2-3.5.1-red.svg)](https://ggplot2.tidyverse.org/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Data Science](https://img.shields.io/badge/Data%20Science-EDA-brightgreen.svg)](https://github.com/topics/data-science)

> A comprehensive analysis of 5,000 highly intelligent individuals from various fields, countries, and time periods. This project explores patterns in intelligence distribution, gender representation, field specialization, and geographical distribution.

## 📊 Quick Overview

| Metric | Value |
|--------|-------|
| **Dataset Size** | 5,000 individuals |
| **Time Period** | 20th Century (1900-2000) |
| **Mean IQ** | 164.77 |
| **Gender Balance** | 49.9% Female, 50.1% Male |
| **Top Field** | Physics (44.3%) |
| **Top Country** | United Kingdom (44.7%) |

## 🎯 Key Insights

### 🧠 Intelligence Distribution
- **85.5%** of individuals have IQ scores ≥ 140
- **29%** are genius level (IQ ≥ 180)
- Remarkably balanced distribution across genders

### ⚖️ Gender Parity
- **Female**: 49.9% (Mean IQ: 165.0)
- **Male**: 50.1% (Mean IQ: 164.8)
- Virtually identical intelligence distributions

### 🔬 Field Concentration
1. **Physics**: 44.3% (Mean IQ: 165.0)
2. **Mathematics**: 19.8% (Mean IQ: 165.0)
3. **Astronomy**: 10.6% (Mean IQ: 164.0)
4. **Chemistry**: 10.2% (Mean IQ: 166.0) ⭐ *Highest IQ*

### 🌍 Geographical Patterns
1. **United Kingdom**: 44.7% (Mean IQ: 165.0)
2. **United States**: 19.7% (Mean IQ: 164.0)
3. **Italy**: 15.7% (Mean IQ: 165.0)
4. **Germany**: 4.9% (Mean IQ: 168.0) ⭐ *Highest IQ*

## 📁 Project Structure

```
Top_Intelligent People/
├── 📊 data/
│   └── top_intelligent.csv          # Main dataset (5,000 records)
├── 📈 plots/
│   ├── iq_distribution.png          # IQ distribution histogram
│   ├── gender_distribution.png      # Gender distribution
│   ├── field_distribution.png       # Top fields of expertise
│   ├── country_distribution.png     # Top countries
│   ├── birth_year_distribution.png  # Birth year distribution
│   ├── iq_vs_birth_year.png        # IQ vs Birth Year scatter plot
│   └── Rplots.pdf                   # Additional R-generated plots
├── 💻 scripts/
│   ├── eda_top_intelligent_people.R # Main EDA script (485 lines)
│   └── test.R                       # Test script
├── 📋 reports/
│   ├── EDA_Summary_Report.md        # Comprehensive analysis report
│   └── README.md                    # Detailed documentation
├── 📁 data_processed/               # For processed/cleaned data
└── README.md                        # This file
```

## 🚀 Getting Started

### Prerequisites

- **R** (version 4.0 or higher)
- **RStudio** (recommended for interactive analysis)

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/top-intelligent-people.git
   cd top-intelligent-people
   ```

2. **Install required R packages**
   ```r
   install.packages(c("tidyverse", "ggplot2", "dplyr", "readr", 
                     "scales", "corrplot", "gridExtra", "viridis", 
                     "knitr", "DT"))
   ```

3. **Run the analysis**
   ```bash
   # From project root
   Rscript scripts/eda_top_intelligent_people.R
   
   # Or from scripts directory
   cd scripts
   Rscript eda_top_intelligent_people.R
   ```

## 📊 Sample Visualizations

### IQ Distribution
![IQ Distribution](plots/iq_distribution.png)

### Gender Distribution
![Gender Distribution](plots/gender_distribution.png)

### Top Fields of Expertise
![Field Distribution](plots/field_distribution.png)

### Top Countries
![Country Distribution](plots/country_distribution.png)

## 📋 Dataset Variables

| Variable | Type | Description |
|----------|------|-------------|
| `Name` | Character | Individual's name |
| `Country` | Character | Country of origin/association |
| `Field of Expertise` | Character | Primary field of work |
| `IQ` | Numeric | Intelligence Quotient score (130-200) |
| `Achievements` | Character | Notable achievements |
| `Birth Year` | Numeric | Year of birth (1900-2000) |
| `Gender` | Character | Male or Female |
| `Notable Works` | Character | Famous works or discoveries |
| `Awards` | Character | Recognition received |
| `Education` | Character | Educational background |
| `Influence` | Character | Areas of influence |

## 🔍 Analysis Components

The EDA includes comprehensive analysis of:

- ✅ **Data Overview** - Basic statistics and structure
- ✅ **Data Cleaning** - Handling missing values and outliers
- ✅ **Univariate Analysis** - Distribution of each variable
- ✅ **Bivariate Analysis** - Relationships between variables
- ✅ **Multivariate Analysis** - Complex interactions
- ✅ **Statistical Testing** - Correlations and significance tests
- ✅ **Visualizations** - Charts and graphs
- ✅ **Key Insights** - Summary of findings

## 📈 Statistical Highlights

### Correlation Analysis
- **IQ vs Birth Year**: Very weak positive correlation (r = 0.026)
- **Gender and Field**: No significant differences across fields
- **Country and IQ**: Germany shows slightly higher average IQ

### Award Patterns
- **Nobel Prize winners** have the highest average IQ (166.0)
- **Self-taught individuals** achieve similar intelligence levels
- **Chemistry** has the highest average IQ among major fields

## ⚠️ Limitations & Considerations

- **Temporal Focus**: Dataset limited to 20th century
- **Geographical Bias**: Western countries dominate
- **Field Bias**: Strong concentration in physical sciences
- **Selection Bias**: Curated rather than random sample

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request. For major changes, please open an issue first to discuss what you would like to change.

### How to Contribute

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Dataset compilation and analysis
- R community for excellent data science tools
- Contributors and reviewers

## 📞 Contact & Links

- **📋 [Detailed Report](reports/EDA_Summary_Report.md)** - Comprehensive analysis findings
- **💻 [Main Script](scripts/eda_top_intelligent_people.R)** - Complete R analysis code
- **📊 [Dataset](data/top_intelligent.csv)** - Raw data file
- **📈 [Visualizations](plots/)** - All generated plots

---

<div align="center">

**Made with ❤️ using R and tidyverse**

[![GitHub stars](https://img.shields.io/github/stars/yourusername/top-intelligent-people?style=social)](https://github.com/yourusername/top-intelligent-people)
[![GitHub forks](https://img.shields.io/github/forks/yourusername/top-intelligent-people?style=social)](https://github.com/yourusername/top-intelligent-people)
[![GitHub issues](https://img.shields.io/github/issues/yourusername/top-intelligent-people)](https://github.com/yourusername/top-intelligent-people/issues)

</div> 