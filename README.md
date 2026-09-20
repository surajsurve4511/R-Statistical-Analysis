# 📊 R — Statistical Analysis, Data Wrangling & Computational Modeling Suite

> Comprehensive educational curriculum and practical laboratory suite in the R programming language, covering foundational data structures, Tidyverse data manipulation (`dplyr`, `tidyr`), statistical hypothesis testing, and advanced data visualization.

---

## 📐 System Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                 R Statistical Computing Environment         │
│  ┌─────────────────────────┐     ┌───────────────────────┐  │
│  │ R Basics & Foundations  │     │ Data Structures       │  │
│  │ (Vectors, Types, Math)  │     │ (Matrices, DFs, Lists)│  │
│  └────────────┬────────────┘     └───────────┬───────────┘  │
└───────────────┼──────────────────────────────┼──────────────┘
                │                              │
                ▼                              ▼
┌─────────────────────────────────────────────────────────────┐
│                 Data Transformation & Cleaning              │
│  ┌───────────────────────────────────────────────────────┐  │
│  │ Tidyverse Ecosystem: `dplyr` & `tidyr` Pipelines      │  │
│  │ • `filter`, `select`, `mutate`, `summarise`, `arrange`│  │
│  │ • Data reshaping, pivoting, and missing value handling│  │
│  └───────────────────────────┬───────────────────────────┘  │
└──────────────────────────────┼──────────────────────────────┘
                               │
                               ▼
┌─────────────────────────────────────────────────────────────┐
│                 Statistical Analysis & Visualizations       │
│  ┌─────────────────────────┐     ┌───────────────────────┐  │
│  │ Statistical Modeling    │     │ Data Visualization    │  │
│  │ • Hypothesis Testing    │     │ • `ggplot2` & Base R  │  │
│  │ • ANOVA & Regressions   │     │ • Distributions & Plots│ │
│  └─────────────────────────┘     └───────────────────────┘  │
└─────────────────────────────────────────────────────────────┘
```

---

## ✨ Key Features

- **Structured Pedagogical Modules**: 7 progressive tutorial scripts guiding learners from zero-knowledge fundamentals to advanced statistical data wrangling.
- **Tidyverse Fluency**: In-depth hands-on scripts mastering modern R data manipulation packages (`dplyr`, `tidyr`).
- **Applied Statistical Research Project**: Includes `Statistics Project.R` and companion technical report `Stastics R project.docx` demonstrating real-world statistical inference.
- **Comprehensive Data Visualization**: Ready-to-render plotting scripts generating publication-grade histograms, scatter plots, boxplots, and correlation heatmaps.
- **Rich Practical Datasets**: Bundled with comprehensive demographic, financial, and scientific datasets in `rprogrammingfullcoursedatasets/`.

---

## 💻 Tech Stack

| Category | Technology | Description |
|---|---|---|
| **Language** | R (v4.0+) | Statistical computing and graphics programming language |
| **IDE / Environment** | RStudio / Posit | Interactive statistical analysis environment |
| **Data Manipulation** | `dplyr`, `tidyr`, `readr` | Modern Tidyverse data manipulation tools |
| **Visualization** | `ggplot2`, Base Graphics | Data charting and graphic export engines |
| **Documentation** | Microsoft Word (`.docx`) | Applied statistics research thesis and report |

---

## 📋 Prerequisites & System Requirements

- **R**: Version 4.0 or higher ([CRAN](https://cran.r-project.org/))
- **RStudio**: Recommended desktop IDE ([Posit](https://posit.co/download/rstudio-desktop/))
- **Recommended R Packages**:
  ```R
  install.packages(c("tidyverse", "ggplot2", "dplyr", "tidyr", "readr"))
  ```

---

## 🚀 Installation & Quickstart

```bash
# 1. Clone or navigate to the R workspace
cd "/home/suraj/Suraj/MY_OS/R/R tutorial demo files/R tutorial demo files"

# 2. Launch R or RStudio in this directory
rstudio . &

# 3. Or run scripts directly from command line with Rscript:
Rscript "1 - R Basics.R"
Rscript "5 - Dplyr and Tidyr.R"
Rscript "7 - Data Visualization in R.R"
Rscript "Statistics Project.R"
```

---

## 📂 Curriculum & Module Index

```
R/
├── Stastics R project.docx                 # Formal statistics project report & findings
├── rprogrammingfullcoursedatasets/         # Comprehensive exercise datasets
└── R tutorial demo files/
    └── R tutorial demo files/
        ├── 1 - R Basics.R                  # Variables, vectors, data types, arithmetic
        ├── 2- matrix, dataframes, lists.R  # Multidimensional arrays, data frames, lists
        ├── 3 - functions and flow control.R# Loops, conditionals, user-defined functions
        ├── 4 - factors and built-in functions.R # Categorical factors & summaries
        ├── 5 - Dplyr and Tidyr.R           # Data wrangling, filtering, pivoting
        ├── 6 - Read and Writing data files.R# File I/O (CSV, TSV, Excel)
        ├── 7 - Data Visualization in R.R   # Statistical plotting & chart export
        └── Statistics Project.R            # Applied hypothesis testing and regression
```

---

## 👤 Author & Attribution

- **Author**: Suraj Prakash Surve
- **Curriculum**: R Statistical Computing Laboratory
- **License**: Open-Source under the [MIT License](LICENSE)
