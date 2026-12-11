# ELSA 2016 Data

## 1. Scope

This document describes only the following file:

```text
elsa_2016_individual_core.csv
```

The file is an individual-level analysis dataset prepared from the English Longitudinal Study of Ageing (ELSA) Wave 8 data. Wave 8 fieldwork spans 2016 and 2017. In the current extraction, the file contains 8,445 rows and 151 columns.

The processed dataset combines selected variables from three ELSA source files:

| Source file | Source domain | Variables in the processed file |
| --- | --- | ---: |
| `wave_8_elsa_data_eul_v2.tab` | Main interview | 124 |
| `wave_8_ifs_derived_variables.tab` | IFS-derived variables | 19 |
| `wave_8_financial_derived_variables.tab` | Financial-derived variables | 8 |

The pension-grid and nurse files were not used. Employment, retirement, work-history, occupational, survey-weight, nurse-visit, and pension-grid variables were not included. No variables were recoded or renamed, and no records were filtered or imputed when this teaching dataset was created.

For exact source files, variable labels, value-label mappings, and extraction notes, consult:

```text
extraction_manifest.csv
```

The manifest should be treated as the primary variable dictionary for this processed CSV file. The original ELSA data dictionaries are retained in the adjacent `../codebook` directory and should be used when questionnaire wording, routing, or derived-variable construction needs to be checked.

## 2. Row structure and identifiers

Each row represents one ELSA Wave 8 respondent. The current file contains 8,445 respondent records and 151 columns.

The original person-level identifier, `idauniq`, was used internally to merge the three source extracts. It was deliberately removed before the integrated teaching file and manifest were written. Consequently:

- the processed file contains no respondent identifier;
- rows cannot be linked safely to other ELSA files or waves;
- row number is not an ELSA identifier and should not be used for external linkage;
- repeated values in household, demographic, or financial fields do not imply duplicate rows.

If a temporary row label is useful within one analysis session, create one after importing the file:

```r
dat$analysis_row <- seq_len(nrow(dat))
```

This label is only a local convenience. It has no meaning in the original ELSA study and must not be presented as a respondent ID.

The interview timing variables show that the current Wave 8 records were collected in both 2016 and 2017:

- `iintdatm`: interview month;
- `iintdaty`: interview year.

Use these variables if the exact interview period matters. Do not assume that every record was collected during calendar year 2016 simply because the dataset folder is named `elsa_2016`.

## 3. Main variable groups

The file contains selected variables from the following conceptual groups:

- Interview and demographic characteristics: interview month and year, age, sex, white/non-white ethnic-origin indicator, couple and marital status, household size and type, housing tenure, and educational qualifications.
- General health and sensory function: self-rated health, long-standing and limiting illness, walking difficulty, eyesight, hearing, and hearing-aid variables.
- Diagnosed conditions: cardiovascular conditions, diabetes, stroke, lung disease, arthritis, cancer, and psychiatric-condition variables. Some fields are confirmation or fed-forward variables and require codebook review before use.
- Physical functioning: falls, mobility limitations, ADL and IADL difficulties, and two timed-walk attempts.
- Health behaviours and activities: smoking, vigorous/moderate/mild physical activity, voluntary work, and caring for another person.
- Cognition and numeracy: date-orientation questions and score, immediate and delayed word recall, animal naming, mathematics score, and selected IFS-derived memory and numeracy indices.
- Psychological well-being: eight CES-D items and derived fields, loneliness and social-isolation items, life satisfaction, and selected CASP-19 items.
- Social participation and contact: organisation and club membership, internet use, and frequency of contact with children, other family members, and friends.
- Income and wealth: benefit-unit total and equivalised income, income quintile, non-pension wealth, non-housing wealth, housing wealth, and corresponding quintiles.

This list is only a conceptual overview. Use `extraction_manifest.csv` for the complete 151-variable inventory. The dataset contains selected items rather than every component of every ELSA instrument. For example, only selected CASP-19 fields are included, so a complete CASP-19 score cannot be constructed from this file alone.

## 4. Reading the CSV in R

```r
data_file <- "elsa_2016_individual_core.csv"

dat <- read.csv(
  data_file,
  stringsAsFactors = FALSE,
  check.names = FALSE,
  na.strings = c("", "NA"),
  fileEncoding = "UTF-8"
)

dim(dat)
head(dat[c("iintdaty", "age", "sex", "hehelf", "cesd_sc")])
```

Basic checks:

```r
nrow(dat)
ncol(dat)
table(dat$iintdaty, useNA = "ifany")
table(dat$sex, useNA = "ifany")
```

The expected dimensions in the current version are 8,445 rows and 151 columns. There is no identifier column on which to run a uniqueness check.

The extraction also provides `elsa_2016_individual_core.rds`. It contains the same integrated columns and may be read in R with:

```r
dat <- readRDS("elsa_2016_individual_core.rds")
```

Neither the CSV nor the RDS file restores ELSA value labels automatically. Use the manifest and original data dictionaries to interpret codes.

## 5. Looking up variable meanings

Use `extraction_manifest.csv` to identify a variable's:

- source file;
- source domain;
- variable label;
- value-label mapping;
- extraction status and notes.

For example:

```r
manifest <- read.csv(
  "extraction_manifest.csv",
  stringsAsFactors = FALSE,
  check.names = FALSE,
  fileEncoding = "UTF-8"
)

subset(
  manifest,
  variable %in% c("hehelf", "headldr", "memtot", "yq5_bu_s")
)
```

The three directly relevant original dictionaries are:

```text
../codebook/wave_8_elsa_data_eul_v2_ukda_data_dictionary.rtf
../codebook/wave_8_ifs_derived_variables_ukda_data_dictionary.rtf
../codebook/wave_8_financial_derived_variables_ukda_data_dictionary.rtf
```

Use the original dictionaries when you need to check the full question wording, eligible sample, routing, reference period, derived-variable construction, or financial definition.

## 6. Important cautions

### 6.1 Special negative codes are not measurements

ELSA retains special numeric codes for non-substantive responses. In many main-interview variables these include:

| Code | Common meaning in the main-interview dictionary |
| ---: | --- |
| `-9` | Refused |
| `-8` | Don't know |
| `-4` | Missing by error |
| `-3` | No valid answer |
| `-2` | Self-completion instrument not completed |
| `-1` | Not applicable |

These codes were deliberately retained during extraction. If they are left unchanged, they can distort means, ranges, regressions, and visualisations. Coding is variable-specific, however, so consult `value_label_map` before cleaning a field.

For a set of main-interview variables whose manifest confirms the standard codes above, one possible cleaning pattern is:

```r
vars <- c("hehelf", "heill", "helim", "hefunc")
special <- c(-9, -8, -4, -3, -2, -1)

dat[vars] <- lapply(dat[vars], function(x) {
  x[x %in% special] <- NA
  x
})
```

Do not apply one global rule to all 151 columns. Some variables use other codes. For example, `scovsa = 11` means “Do not know,” and `age = 99` represents respondents born on or before 29 February 1912 rather than an ordinary exact age of 99.

### 6.2 Financial variables require a different missing-code rule

The financial-derived variables use codes such as:

- `-999`: not imputed;
- `-998`: non-sample member;
- `-995`: institutional respondent.

These should be distinguished from legitimate negative wealth. Net wealth and non-housing wealth can genuinely be below zero when liabilities exceed assets. Therefore, do not convert every negative financial value to missing.

For selected financial variables, a safer pattern is:

```r
financial_vars <- c(
  "totinc_bu_s", "eqtotinc_bu_s", "yq5_bu_s",
  "nettotw_bu_s", "totwq5_bu_s", "tnhwq5_bu_s",
  "nettotnhw_bu_s", "nethw_bu_s"
)
financial_special <- c(-999, -998, -995)

dat[financial_vars] <- lapply(dat[financial_vars], function(x) {
  x[x %in% financial_special] <- NA
  x
})
```

`BU` denotes the benefit-unit basis used by the financial-derived source file. A benefit-unit value should not automatically be interpreted as an individual respondent's personal income or wealth. Check the financial data dictionary before choosing the unit of interpretation.

### 6.3 Missingness often reflects questionnaire routing

Many questions were asked only of eligible respondents. Examples include:

- `helim`, which follows a report of long-standing illness;
- `heska`, which follows smoking-history questions;
- `wpvw`, which depends on voluntary-work responses;
- timed-walk results, which depend on eligibility, attempted completion, and interviewer safety decisions;
- internet activities, which depend on internet use;
- contact questions, which depend on the relevant family or friendship context;
- self-completion questions, which may be absent when that instrument was not completed.

Missing, not-applicable, proxy, and nonresponse categories are not interchangeable. Do not recode all of them as “No.” Report the analysis denominator when questionnaire routing substantially changes the available sample.

### 6.4 Proxy and partial respondents

Some IFS-derived cognition, numeracy, and psychological variables use special codes for proxy or partial respondents. For example, `-1` can mean “proxy or partial respondent” rather than an observed low score.

Before analysing a scale or score:

1. inspect its `value_label_map`;
2. exclude or separately describe non-substantive response codes;
3. report the number of respondents with a valid value;
4. avoid comparing groups whose missingness is driven by different eligibility or response modes without discussing that limitation.

### 6.5 Cognitive variables have major availability differences

The current file contains both item-level cognition measures and several derived indices, but their availability is not uniform.

- `memtot` equals `-3` for all 8,445 rows; its dictionary defines `-3` as “not asked this wave.”
- `memtotb` also equals `-3` for all 8,445 rows, but its dictionary provides no value label for that code. It is therefore unavailable for analysis in the current file, and the meaning of `-3` should not be inferred from another variable.
- `nright`, `numtype5`, `numtype4`, and `numtype2` have only 202 non-negative values in the current file. Any use of these numeracy variables requires an explicit eligible-sample explanation.
- Item-level fields such as `cflisen`, `cflisd`, `cfani`, `cfdscr`, and `cfmscr` may be more useful, but their special codes and valid ranges must still be checked.

Always inspect a proposed variable before analysis:

```r
table(dat$memtot, useNA = "ifany")
table(dat$numtype5, useNA = "ifany")
summary(dat$cflisen)
```

### 6.6 Scale components must not be combined mechanically

Several groups contain a mixture of positive and negative wording or only a subset of a published scale:

- `psceda`–`pscedh` are eight CES-D items; `pscedd` and `pscedf` are positively worded.
- `scfeela`–`scfeele` include different loneliness and social-connection statements.
- `scqola` and `scqols` are selected CASP-19 items, not the complete scale.
- ADL and IADL variables cover different activities and should be combined only under a documented scoring rule.

Use the official ELSA scoring documentation or a clearly cited published rule before constructing a total score. Do not simply sum the raw numeric codes.

### 6.7 Disease fields are not all simple prevalence indicators

The health section contains current confirmation questions, fed-forward information, disease-category fields, and condition-specific items. A label such as “confirms diagnosis” may be part of a routed confirmation process rather than a question asked identically of every respondent.

In particular, do not assume that all variables beginning with `hedac`, `hedbd`, or `hepsy` share the same response structure. Review each label, value mapping, eligibility rule, and missingness pattern before estimating disease prevalence or counting conditions.

### 6.8 Cross-sectional interpretation

This teaching file contains one ELSA wave and no respondent identifier for longitudinal linkage. It supports description, group comparison, exploratory association, and visualisation. It does not by itself establish temporal order or causal effects.

Phrase results as patterns, differences, or associations. For example, use “lower wealth was associated with poorer self-rated health in the analysed Wave 8 records,” not “lower wealth caused poorer health.”

### 6.9 Survey weights are not included

No ELSA survey-weight variables are present in this teaching dataset. Unweighted summaries describe the 8,445 records in the supplied file; they should not automatically be presented as population-representative estimates for older people in England.

State clearly that analyses are unweighted unless an authorised, correctly linked weight variable is supplied separately. Because `idauniq` is absent, weights cannot be safely merged into this file after distribution.
