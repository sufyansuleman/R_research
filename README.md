# Research with R

[![DOI](https://zenodo.org/badge/github/1515577259.svg)](https://doi.org/10.5281/zenodo.25730078)

**Case studies with real data from biology and health**

A free Quarto book for master's students, PhD students and other researchers in biology and health. It has 13 small projects with
real data and simple tidyverse code, from the question to the sentence in the paper.

**Live site** https://sufyansuleman.github.io/R_research/

## Four Courses

| Course | Website | Repository |
| --- | --- | --- |
| 1. Getting Started with R | [Open](https://sufyansuleman.github.io/R_basic/) | R_basic |
| 2. Data Analysis with R | [Open](https://sufyansuleman.github.io/R_analysis/) | R_analysis |
| 3. Research with R | [Open](https://sufyansuleman.github.io/R_research/) | R_research |
| 4. Statistics with R | [Open](https://sufyansuleman.github.io/R_statistics/) | R_statistics |

## Content

- [Clinical Trial, Streptomycin for Tuberculosis](case-studies/clinical-trial.qmd)
- [Maternal Health, Birth Weight and Smoking](case-studies/birth-weight.qmd)
- [Global Health, Income and Life Expectancy](case-studies/global-health.qmd)
- [Infectious Disease, Tuberculosis in the World](case-studies/tuberculosis.qmd)
- [Cancer Research, Survival after Treatment](case-studies/cancer-survival.qmd)
- [Epidemiology, Obesity and Diabetes](case-studies/epidemiology.qmd)
- [Environmental Health, Ozone on Hot Days](case-studies/environment.qmd)
- [Plant Science, Fertiliser in a Field Trial](case-studies/plant-science.qmd)
- [Ecology, Plant Species in Dune Meadows](case-studies/ecology.qmd)
- [Neuroscience, Reaction Time without Sleep](case-studies/neuroscience.qmd)
- [Laboratory, Protein from a Standard Curve](case-studies/laboratory.qmd)
- [Genetics, Genes for Cholesterol](case-studies/genetics.qmd)
- [Gene Expression, Cells Treated with a Steroid](case-studies/gene-expression.qmd)

Three more pages help learners do the same with their own data. [Clean a Messy File](programme/messy-data.qmd) is practice with a made-up
Excel file, and then come [Plan Your Project](programme/plan-your-project.qmd) and [Your Own Case Study](programme/own-case-study.qmd).

## Running the Book Locally

1. Clone this repository and open `R_research.Rproj` in RStudio.
2. Install the required packages.

   ```r
   install.packages(c(
     "here", "tidyverse", "usethis", "webexercises", "knitr",
     "rmarkdown", "broom", "haven", "gtsummary", "survey",
     "survival", "medicaldata", "gapminder", "vegan", "lme4",
     "readxl", "janitor", "rstatix",
     "BiocManager"
   ))
   BiocManager::install("DESeq2")
   ```

3. Install [Quarto](https://quarto.org/docs/get-started/), then run `quarto preview` for a live preview or `quarto render`
   to build the site in `_book/`.
4. After you change a case study, render it and commit its folder in `_freeze/` too. The website build uses these saved results. It doesn't
   install DESeq2, so it fails if the saved results for the gene expression page are out of date.

## Project Structure

| Path | Description |
| --- | --- |
| `case-studies/` | The case studies |
| `programme/` | Start page and pages for your own project |
| `appendix/` | Glossary, troubleshooting, references, acknowledgements |
| `data/` | Datasets used in the course |
| `R/` | Helper scripts |
| `includes/` | Shared assets |

## Data

The license below covers the text and the code of the course. The data has its own terms.

| Folder | Source | Terms |
| --- | --- | --- |
| `data/nhanes/` | [NHANES 2017-2018](https://wwwn.cdc.gov/nchs/nhanes/), CDC | Public domain |
| `data/airway/` | Himes and others (2014), from the Bioconductor package `airway` | LGPL |
| `data/gwas/` | Sakaue and others (2021), [GWAS Catalog GCST90018961](https://www.ebi.ac.uk/gwas/studies/GCST90018961) | CC0 |
| `data/tb/` | [WHO tuberculosis burden estimates](https://extranet.who.int/tme/generateCSV.asp?ds=estimates), downloaded 28 December 2026, not changed | [WHO terms](https://www.who.int/about/policies/publishing/data-policy/terms-and-conditions), credit WHO and the reporting countries |
| `data/messy/` | Made up for this course by `R/make-walking-data.R` | Same as the course |

## License

This work is licensed under a
[Creative Commons Attribution 4.0 International License](LICENSE.md)
(CC BY 4.0).

## Authors

- **Sufyan Suleman** - Department of Biomedicine, Faculty of Health,
  Aarhus University, Denmark
- **Asmat Ullah** - Department of Biomedicine, Faculty of Health,
  Aarhus University, Denmark

## Citation

> Suleman, S., & Ullah, A. (2026). *Research with R: Case studies with real data from biology and health*. Zenodo.
> <https://doi.org/10.5281/zenodo.25730078>

```bibtex
@misc{suleman_research_with_r,
  author = {Suleman, Sufyan and Ullah, Asmat},
  title  = {Research with R: Case studies with real data from biology and health},
  year   = {2026},
  publisher = {Zenodo},
  doi    = {10.5281/zenodo.25730078},
  url    = {https://doi.org/10.5281/zenodo.25730078}
}
```
