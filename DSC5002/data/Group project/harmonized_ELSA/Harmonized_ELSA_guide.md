# Gateway Harmonized ELSA Data

## 1. Scope

This document describes the group-project dataset:

```text
gh_elsa_h.tab
```

The accompanying documentation is:

```text
5050_gateway_harmonized_elsa_h_2002-2023.pdf
```

This is the Gateway Harmonized ELSA dataset, Version H, covering ELSA Waves 1-10 from 2002 to 2023. It is a harmonized, longitudinal, individual-level file derived from the English Longitudinal Study of Ageing.

The documentation should be treated as the primary codebook. It explains variable construction, wave coverage, missing-value codes, weights, cross-wave differences, and cross-study differences with HRS-style harmonized datasets.

## 2. Study design and waves

ELSA is a panel survey of people aged 50 and over and their partners living in private households in England. It was designed to support research on health, economic position, quality of life, family, work, cognition, and aging, and to be comparable with HRS-family studies.

The harmonized file covers ten main interview waves:

| Wave | Fieldwork period | Notes |
| ---: | --- | --- |
| 1 | March 2002 to March 2003 | Baseline sample |
| 2 | June 2004 to July 2005 | Follow-up |
| 3 | May 2006 to August 2007 | Includes a refreshment sample |
| 4 | May 2008 to July 2009 | Includes a refreshment sample |
| 5 | June 2010 to July 2011 | Follow-up |
| 6 | May 2012 to June 2013 | Includes a refreshment sample |
| 7 | June 2014 to May 2015 | Includes a refreshment sample |
| 8 | May 2016 to June 2017 | Follow-up |
| 9 | June 2018 to July 2019 | Includes a refreshment sample |
| 10 | October 2021 to March 2023 | Includes a refreshment sample |

Version H incorporates Wave 10 and reports 21,679 person records in the harmonized file. For any analysis, use wave-response indicators to determine who was observed in the relevant wave.

Important wave-status variables include:

| Variable pattern | Meaning |
| --- | --- |
| `inwW` | Indicates whether the individual responded in wave `W`, where `W = 1, ..., 10` |
| `inwWsc` | Indicates whether the individual returned the self-completion questionnaire in wave `W` |
| `inwWn` | Indicates nurse-interview participation where available |
| `inwWlh` | Indicates life-history interview participation |
| `rWiwstat` | Respondent interview and mortality status in wave `W` |
| `sWiwstat` | Current-wave spouse interview and mortality status |

## 3. Row structure and identifiers

The dataset is stored in a wide or "fat" longitudinal format. Each row represents one individual, and wave-specific variables are stored as separate columns.

The main identifiers are:

| Column | Level | Meaning |
| --- | --- | --- |
| `idauniq` | Individual | Numeric unique individual identifier |
| `idauniqc` | Individual | Character version of `idauniq`, preserving leading zeros |
| `pn` / `pnc` | Individual within household | Person number |
| `hhWhhid` | Household, wave-specific | Household identifier in wave `W` |
| `hWcoupid` | Couple, wave-specific | Couple identifier in wave `W` |
| `sWidauniq` | Spouse, wave-specific | Current-wave spouse identifier |

Use `idauniq` or `idauniqc` for merging with other ELSA files. Household identifiers can change across waves, so do not use a household identifier plus person number as the primary longitudinal person key.

## 4. Variable naming convention

Most Gateway Harmonized ELSA variables follow a structured naming pattern.

| Prefix or marker | Meaning |
| --- | --- |
| `r` | Respondent-level variable |
| `s` | Spouse-level variable |
| `h` | Couple or financial-unit variable |
| `hh` | Full household variable |
| `1` to `10` | Wave number |
| `a` | Time-invariant or all-wave variable |
| `_e` | ELSA-specific harmonized version; check comparability notes |

Examples:

| Variable | Meaning |
| --- | --- |
| `r1smoken` | Respondent smoking status in Wave 1 |
| `s2hlthlm` | Spouse health limitation in Wave 2 |
| `rabyear` | Respondent birth year, not wave-specific |
| `rWnrshom` in the codebook | Refers to the family of wave-specific variables such as `r8nrshom`, `r9nrshom`, and `r10nrshom` |

Before comparing variables across countries or with HRS-family datasets, check the codebook's "Cross-Study Differences with the HRS" section.

## 5. Main variable groups

The codebook organizes variables into conceptual sections, including:

- Demographics, identifiers, and weights.
- Health.
- Health care utilization and insurance.
- Cognition.
- Financial and housing wealth.
- Income and consumption.
- Family structure.
- Employment history.
- Retirement and expectations.
- Pension.
- Physical measures.
- Assistance and caregiving.
- Stress.
- Housing and environment.
- End-of-life planning.
- Childhood.
- Psychosocial measures.
- Contextual variables.

This list is only a conceptual overview. Use `5050_gateway_harmonized_elsa_h_2002-2023.pdf` for exact variable names, wave availability, coding, original ELSA source variables, and descriptive distributions.

## 6. Reading the data in R

The file is distributed as a tab-delimited `.tab` file. Because the file is large, it is often better to read only the variables needed for a project.

Simple full-file import:

```r
data_file <- "gh_elsa_h.tab"

dat <- read.delim(
  data_file,
  stringsAsFactors = FALSE,
  check.names = FALSE,
  na.strings = c("", "NA")
)

dim(dat)
names(dat)[1:20]
```

Selected-variable import with `readr`:

```r
library(readr)

dat <- read_tsv(
  "gh_elsa_h.tab",
  col_select = c(
    idauniq, idauniqc,
    inw1, inw2, inw3, inw4, inw5, inw6, inw7, inw8, inw9, inw10,
    r1iwstat, r10iwstat
  )
)
```

Useful initial checks:

```r
table(dat$inw1, useNA = "ifany")
table(dat$inw10, useNA = "ifany")
table(dat$r1iwstat, useNA = "ifany")
table(dat$r10iwstat, useNA = "ifany")
```

When analyzing one wave, first restrict the sample to respondents who participated in that wave. For example:

```r
w10 <- subset(dat, inw10 == 1)
```

When analyzing change over time, define a longitudinal sample explicitly. For example, respondents observed in both Wave 1 and Wave 10:

```r
w1_w10 <- subset(dat, inw1 == 1 & inw10 == 1)
```

## 7. Looking up variable meanings

Use `5050_gateway_harmonized_elsa_h_2002-2023.pdf` to check:

- the variable label and type;
- which waves contain the variable;
- how the harmonized variable was constructed;
- cross-wave wording or routing differences;
- cross-study differences with HRS-style variables;
- descriptive statistics or categorical frequencies;
- original ELSA variables used.

The codebook often writes variables with `W` as a wave placeholder. For example, `rWiwstat` represents `r1iwstat`, `r2iwstat`, ..., `r10iwstat`.

## 8. Difference from the CHARLS 2020 cross-sectional teaching dataset

This harmonized group-project file is different from the individual-coursework `charls_2020_individual_core_with_family.csv` described in `CHARLS_2020_guide.md`.

| Feature | CHARLS 2020 individual coursework file | Gateway Harmonized ELSA group-project file |
| --- | --- | --- |
| Time structure | One survey wave, cross-sectional | Ten-wave longitudinal panel |
| Country | China | England |
| Main purpose | Simpler student-facing EDA dataset | Longitudinal and harmonized aging-study analysis |
| Variable names | Mostly original CHARLS variable names | Harmonized HRS-style variable names |
| Row meaning | One respondent in the 2020 extraction | One individual with wave-specific columns |
| Variable scope | Selected variables only | Broad harmonized domains across health, wealth, family, work, care, stress, childhood, housing, and context |
| Missing values | CSV missing values; consult extraction manifest | Special missing codes with variable-specific meanings |
| Analysis focus | Descriptive cross-sectional comparison | Change over time, attrition, wave-specific participation, and repeated measures |
| Documentation | `extraction_manifest.csv` and source codebook | Gateway harmonized codebook PDF |

The 2020 coursework file is easier for single-wave descriptive EDA. The harmonized ELSA file is more powerful but requires more careful handling of waves, missing codes, sample membership, weights, and variable construction.

## 9. Important cautions

### 9.1 Define the analytic wave or longitudinal sample

Do not assume that every individual appears in every wave. Use `inwW` and `rWiwstat` to define the analysis sample before calculating descriptive statistics.

### 9.2 Check wave availability

Not every measure is available in every wave. Some measures are collected only in the core interview, self-completion questionnaire, nurse interview, or life-history interview. The codebook's "Waves" column should be checked before building a longitudinal chart or comparing trajectories.

### 9.3 Interpret missing values carefully

Missing values may indicate nonresponse, refusal, routing skips, spouse nonresponse, institutional interviews, or not being observed in that wave. The coding scheme is variable-specific.

Common missing codes include:

| Code | General meaning |
| --- | --- |
| `.` | Reference person did not respond to this wave |
| `.d` | Don't know |
| `.r` | Refused |
| `.m` | Other missing |
| `.u` | Respondent is not married or partnered, for spouse variables |
| `.v` | Spouse did not respond, for spouse variables |

### 9.4 Use weights when making population claims

ELSA provides cross-sectional and longitudinal weights, as well as stratification and cluster variables. For classroom exploratory analysis, unweighted descriptive plots may be acceptable if clearly labeled as sample descriptions. For population estimates, students should use the appropriate wave-specific weights and survey design variables.

### 9.5 Financial variables use specific units and imputations

Financial variables are expressed in current pounds. Income variables in the harmonized file are generally expressed as yearly equivalents for comparability. Some financial variables involve imputation or derived construction; consult the codebook and ELSA financial documentation before interpreting them.

### 9.6 Do not overclaim causality

Although this is a longitudinal file, repeated observations alone do not establish causality. Students should describe changes, transitions, associations, and subgroup patterns, and should avoid causal claims unless their design explicitly supports them.

