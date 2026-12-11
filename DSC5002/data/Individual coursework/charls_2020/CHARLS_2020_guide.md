# CHARLS 2020 Data

## 1. Scope

This document describes only the following file:

```text
charls_2020_individual_core_with_family.csv
```

The file is an individual-level analysis dataset prepared from the CHARLS 2020 data. In the current extraction, it contains 19,395 rows and 417 columns.

The original CHARLS questionnaire documentation is:

```text
CHARLS_2020_Codebook.pdf
```

For the exact variable labels, source files, value-label mappings, and R classes used in this extraction, consult:

```text
extraction_manifest.csv
```

The manifest should be treated as the primary variable dictionary for this processed CSV file.

## 2. Row structure and identifiers

Each row represents one CHARLS respondent. The current file contains 19,395 respondent records and 417 columns.

The identifier columns are:

| Column | Level | Meaning | Expected uniqueness |
| --- | --- | --- | --- |
| `ID` | Individual | Unique identifier for a respondent | Normally unique in this file |
| `householdID` | Household | Identifier shared by respondents from the same household | Not unique |
| `communityID` | Community | Identifier for the respondent's community | Not unique |

Treat all three identifiers as character strings. They may contain leading zeros, so do not convert them to numeric values. `householdID` and `communityID` are grouping keys rather than individual-level identifiers. Family and social-support fields may therefore have the same household-related values for respondents sharing a `householdID`.

Useful checks after importing the file:

```r
anyDuplicated(dat$ID)
length(unique(dat$householdID))
length(unique(dat$communityID))
```

Do not infer substantive information from the digits within an identifier. Use the complete identifier as a key when linking or grouping observations.

## 3. Main variable groups

The file contains selected variables from the following conceptual groups:

- Demographic background: sex, date-of-birth components, residence and hukou, education, marital status, insurance, living arrangements, and age.
- Health status and functioning: self-rated health, current doctor-diagnosed disease indicators, previous-interview disease indicators, outpatient and inpatient service indicators (`da005`–`da009`), falls, pain, sleep, physical activity, smoking, and alcohol-related variables.
- Social and digital activities: activities in the last month, internet-use devices and activities, mobile-phone payment, WeChat, and WeChat Moments.
- ADL/IADL: `db001`–`db023`, including both difficulty items and related “Anyone Ever Helped” items.
- Cognitive and psychological measures: orientation, memory, serial subtraction, drawing, word recall, and depression-related items.
- Family and social support: contact with children and transfers to or from children.
- Individual income: wages, income components, and pension receipt.

This list is only a conceptual overview. Use `extraction_manifest.csv` for the complete variable inventory.

## 4. Reading the CSV in R

Keep the identifier columns as character variables so that leading zeros are not lost.

```r
data_file <- "charls_2020_individual_core_with_family.csv"

dat <- read.csv(
  data_file,
  stringsAsFactors = FALSE,
  check.names = FALSE,
  na.strings = c("", "NA"),
  fileEncoding = "UTF-8",
  colClasses = c(
    ID = "character",
    householdID = "character",
    communityID = "character"
  )
)

dim(dat)
head(dat[c("ID", "householdID", "xrage", "da001")])
```

Basic checks:

```r
nrow(dat)
ncol(dat)
anyDuplicated(dat$ID)
length(unique(dat$householdID))
```

The expected number of rows in the current version is 19,395. The individual identifier `ID` should normally be unique.

## 5. Looking up variable meanings

Use `extraction_manifest.csv` to identify a variable's:

- source file;
- conceptual source group;
- variable label;
- value-label mapping;
- R class.

For example:

```r
manifest <- read.csv(
  "extraction_manifest.csv",
  stringsAsFactors = FALSE,
  check.names = FALSE,
  fileEncoding = "UTF-8"
)

subset(manifest, variable %in% c("da001", "zdisease_1_", "db001"))
```

Use `CHARLS_2020_Codebook.pdf` when the questionnaire wording, skip pattern, reference period, or response-category meaning needs to be checked in the original documentation.

## 6. Important cautions

### 6.1 `zdisease_*` is a previous-interview measure

`zdisease_1_`–`zdisease_15_` indicate whether the respondent had a doctor-diagnosed disease listed in the previous interview at `ZIWTime`. They are not the same as the current-wave disease indicators.

- `da003_i_`: current-wave doctor-diagnosed disease indicator.
- `xchrodistype_i_`: disease name for disease slot `i`.
- `zdisease_i_`: previous-interview doctor-diagnosed disease flag.

The codebook gives `1 = Yes` for `zdisease_*`. An empty value should not automatically be recoded as `0`; it may indicate that the previous disease record was unavailable or not applicable.

For a current disease analysis, use `da003_i_`. For a longitudinal or prior-disease analysis, use `zdisease_i_` with an explicit missing-data rule.

### 6.2 Variables with sub-items

The raw data do not contain bare variables named `da038`, `da041`, or `da042`. The extracted columns are their sub-items:

- `da038_s1`–`da038_s9`;
- `da041_s1`–`da041_s5`;
- `da042_s1`–`da042_s6`.

The same principle applies to many other CHARLS variables with `_s` or numbered suffixes.

### 6.3 `db001`–`db023` are not all the same type

The range `db001`–`db023` includes both:

- functional difficulty questions, such as dressing, bathing, eating, shopping, and managing money;
- follow-up questions asking whether anyone has helped the respondent.

Do not combine all 23 variables into one scale without checking the labels in `extraction_manifest.csv` and the original codebook.

### 6.4 Missing values and skip patterns

Many variables are conditionally asked. For example, internet-related questions are relevant only to respondents who report using the internet, and help-related questions may be asked only when a functional difficulty is reported. Missingness therefore often reflects questionnaire routing rather than random nonresponse.

The CSV does not retain Stata variable labels or value labels. During extraction with `haven`, Stata user-defined missing values were converted to `NA`; empty CSV cells should be treated as missing unless the variable documentation specifies otherwise.

Value coding is variable-specific. Do not assume that `1` always means “Yes” or that `2` always means “No”; check `value_label_map` in `extraction_manifest.csv`.

### 6.5 Reference periods

Variables containing wording such as “since ZIWTime” refer to the period since the respondent's last interview. They should not automatically be interpreted as events occurring during calendar year 2020.
