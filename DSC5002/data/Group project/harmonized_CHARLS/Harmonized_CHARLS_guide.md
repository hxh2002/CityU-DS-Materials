# Gateway Harmonized CHARLS Data

## 1. Scope

This document describes the group-project dataset:

```text
GH_CHARLS_d2.dta
```

The accompanying documentation is:

```text
Harmonized_CHARLS_D.2.pdf
```

This is the Gateway Harmonized CHARLS dataset, Version D.2, covering CHARLS Waves 1-4 from 2011 to 2018. It is a harmonized, longitudinal, individual-level file derived from the China Health and Retirement Longitudinal Study.

The documentation should be treated as the primary codebook. It explains variable construction, wave coverage, missing-value codes, cross-wave differences, and cross-study differences with HRS-style harmonized datasets.

## 2. Study design and waves

CHARLS is a panel survey of people aged 45 and over in China, with spouses or partners interviewed regardless of age. It was designed to be comparable with HRS-family aging studies such as HRS, ELSA, and SHARE.

The harmonized file covers four main waves:

| Wave | Fieldwork period | Notes |
| ---: | --- | --- |
| 1 | June 2011 to March 2012 | Baseline sample |
| 2 | July 2013 to January 2014 | Includes a refreshment sample |
| 3 | July 2015 to January 2016 | Includes a refreshment sample |
| 4 | July to November 2018 | Includes a refreshment sample |

The file includes individuals interviewed at least once, including respondents and current or former spouses. For any analysis, use the wave-response indicators to determine who was observed in the relevant wave.

Important wave-status variables include:

| Variable pattern | Meaning |
| --- | --- |
| `inwW` | Indicates whether the individual responded in wave `W`, where `W = 1, 2, 3, 4` |
| `rWiwstat` | Respondent interview and mortality status in wave `W` |
| `sWiwstat` | Current-wave spouse interview and mortality status |

The codebook reports wave-specific respondent counts. For example, the response-indicator table lists 17,708 respondents in Wave 1, 18,612 in Wave 2, 21,097 in Wave 3, and 19,816 in Wave 4.

## 3. Row structure and identifiers

The dataset is stored in a wide or "fat" longitudinal format. Each row represents one individual, and wave-specific variables are stored as separate columns.

The main identifiers are:

| Column | Level | Meaning |
| --- | --- | --- |
| `ID` | Individual | Unique person identifier from Wave 2 onward |
| `ID_w1` | Individual | Wave 1 person identifier |
| `householdID` | Household | Household identifier from Wave 2 onward |
| `householdID_w1` | Household | Wave 1 household identifier |
| `communityID` | Community | Community identifier |
| `hWcoupid` | Couple, wave-specific | Couple identifier in wave `W` |
| `sWid` | Spouse, wave-specific | Current-wave spouse identifier |

Treat character identifiers as strings. Do not convert identifiers to numeric values when preserving leading zeros matters. For Wave 1 linkage to original CHARLS files, consult the identifier section of the codebook because Wave 1 uses different identifier variables.

## 4. Variable naming convention

Most Gateway Harmonized CHARLS variables follow a structured naming pattern.

| Prefix or marker | Meaning |
| --- | --- |
| `r` | Respondent-level variable |
| `s` | Spouse-level variable |
| `h` | Couple or financial-unit variable |
| `hh` | Full household variable |
| `1`, `2`, `3`, `4` | Wave number |
| `a` | Time-invariant or all-wave variable |
| `_c` | CHARLS-specific harmonized version; check comparability notes |

Examples:

| Variable | Meaning |
| --- | --- |
| `r1shlt` | Respondent self-rated health in Wave 1 |
| `s2hlthlm` | Spouse health limitation in Wave 2 |
| `rabyear` | Respondent birth year, not wave-specific |
| `rWdoctor1m` in the codebook | Refers to the family of wave-specific variables `r1doctor1m` through `r4doctor1m` |

Before comparing variables across countries or with HRS-family datasets, check the codebook's "Cross-Study Differences with the HRS" section.

## 5. Main variable groups

The codebook organizes variables into conceptual sections, including:

- Demographics and identifiers.
- Health.
- Health care utilization and insurance.
- Cognition.
- Financial and housing wealth.
- Income and consumption.
- Family structure.
- Employment history.
- Retirement.
- Pension.
- Physical measures.
- Assistance and caregiving.
- Stress.
- End-of-life planning.
- Psychosocial measures.
- Contextual variables.

This list is only a conceptual overview. Use `Harmonized_CHARLS_D.2.pdf` for exact variable names, wave availability, coding, original CHARLS source variables, and descriptive distributions.

## 6. Reading the data in R

The file is distributed as a Stata `.dta` file. A typical R workflow is:

```r
library(haven)

data_file <- "GH_CHARLS_d2.dta"
dat <- read_dta(data_file)

dim(dat)
names(dat)[1:20]
```

Useful initial checks:

```r
table(dat$inw1, useNA = "ifany")
table(dat$inw2, useNA = "ifany")
table(dat$inw3, useNA = "ifany")
table(dat$inw4, useNA = "ifany")

table(dat$r1iwstat, useNA = "ifany")
```

When analyzing one wave, first restrict the sample to respondents who participated in that wave. For example:

```r
w1 <- subset(dat, inw1 == 1)
```

When analyzing change over time, define a longitudinal sample explicitly. For example, respondents observed in both Wave 1 and Wave 4:

```r
w1_w4 <- subset(dat, inw1 == 1 & inw4 == 1)
```

## 7. Looking up variable meanings

Use `Harmonized_CHARLS_D.2.pdf` to check:

- the variable label and type;
- which waves contain the variable;
- how the harmonized variable was constructed;
- cross-wave wording or routing differences;
- cross-study differences with HRS-style variables;
- descriptive statistics or categorical frequencies;
- original CHARLS variables used.

The codebook often writes variables with `W` as a wave placeholder. For example, `rWdoctor1m` represents `r1doctor1m`, `r2doctor1m`, `r3doctor1m`, and `r4doctor1m`.

## 8. Difference from the CHARLS 2020 cross-sectional teaching dataset

This harmonized group-project file is different from the individual-coursework `charls_2020_individual_core_with_family.csv` described in `CHARLS_2020_guide.md`.

| Feature | CHARLS 2020 individual coursework file | Gateway Harmonized CHARLS group-project file |
| --- | --- | --- |
| Time structure | One survey wave, cross-sectional | Four-wave longitudinal panel |
| Main purpose | Simpler student-facing EDA dataset | Longitudinal and harmonized aging-study analysis |
| Variable names | Mostly original CHARLS variable names | Harmonized HRS-style variable names |
| Row meaning | One respondent in the 2020 extraction | One individual with wave-specific columns |
| Variable scope | Selected variables only | Broad harmonized domains across health, wealth, family, work, care, stress, and context |
| Missing values | CSV missing values; consult extraction manifest | Stata-style special missing codes with variable-specific meanings |
| Analysis focus | Descriptive cross-sectional comparison | Change over time, attrition, wave-specific participation, and repeated measures |
| Documentation | `extraction_manifest.csv` and source codebook | Gateway harmonized codebook PDF |

The 2020 coursework file is easier for single-wave descriptive EDA. The harmonized CHARLS file is more powerful but requires more careful handling of waves, missing codes, sample membership, weights, and variable construction.

## 9. Important cautions

### 9.1 Define the analytic wave or longitudinal sample

Do not assume that every individual appears in every wave. Use `inwW` and `rWiwstat` to define the analysis sample before calculating descriptive statistics.

### 9.2 Check wave availability

Not every measure is available in every wave. The codebook's "Waves" column should be checked before building a longitudinal chart or comparing trajectories.

### 9.3 Interpret missing values carefully

Missing values may indicate nonresponse, refusal, routing skips, spouse nonresponse, age ineligibility, or not being observed in that wave. The coding scheme is variable-specific.

Common missing codes include:

| Code | General meaning |
| --- | --- |
| `.` | Reference person did not respond to this wave |
| `.d` | Don't know |
| `.r` | Refused |
| `.m` | Other missing |
| `.s` | Skipped due to routing |
| `.u` | Respondent is not married or partnered, for spouse variables |
| `.v` | Spouse did not respond, for spouse variables |

### 9.4 Use weights when making population claims

The documentation describes cross-sectional and longitudinal weights, as well as survey-design considerations. For classroom exploratory analysis, unweighted descriptive plots may be acceptable if clearly labeled as sample descriptions. For population estimates, students should use the appropriate wave-specific weights and survey design variables.

### 9.5 Financial variables may be imputed and nominal

The harmonized file includes imputed wealth, income, and consumption measures. Financial variables are expressed in current Chinese yuan. Longitudinal financial comparisons may require inflation adjustment and careful use of imputation flags.

### 9.6 Do not overclaim causality

Although this is a longitudinal file, repeated observations alone do not establish causality. Students should describe changes, transitions, associations, and subgroup patterns, and should avoid causal claims unless their design explicitly supports them.

