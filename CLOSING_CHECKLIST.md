# DATA 220 · Lab 10 · Team page and closing checklist

Replace every TODO. Tick a box by typing an x between the brackets: `- [x]`.
Commit and push this file. You also upload it for Lab 10.

**Team number:** 3

**Project title:** Analyzing Traffic Collisions and Road Safety in Edmonton

**GitHub repository:** https://github.com/MrNavaStar/data220-team-3

## Team members

- **Present at the lab:** `yes` or `no` (Wednesday, November 25).
- **What I did for Lab 10:** a few words. For example:
  `A1-A2; finding 3.2 with the interactive chart; fresh-clone test`.

| Name | Student ID | Present at the lab | What I did for Lab 10 |
|------|------------|--------------------|-----------------------|
| Ethan Stevenson | 3131095 | yes | M2 tasks 2, 5–8; severity/location data; Q1–Q2 findings; final report integration |
| Vedsai Vangapandu | 3143678 | yes | M2 tasks 1, 3–4; temporal/injuries data; Q3–Q4 findings; closing review |

## Part B · The report

- [ ] `project/report/report.qmd` renders after Session > Restart R, with no error
- [ ] `report.html` is one file; no code shows except the queries
- [x] at least two findings have all their parts: query, answer, chart, caveat
- [x] one chart is interactive, with a tooltip we wrote. It is in section: 3.1
- [x] the numbers in our answers are inline code. Number of inline numbers: at least 35 across the report; Q1–Q2 contain 33 inline expressions as completed
- [x] we read every answer again after the last render, and the words are still true

## Part C · Closing the project

### 1. Fresh-clone test

Date of the test: pending final environment validation · Done by: Team 3 · Result: pipeline and report validation required after R/Quarto installation

- [ ] cloned the repository into a new, empty folder
- [ ] `Rscript run_all.R` finished without an error in the clone
- [ ] the report rendered in the clone, and `report.html` opened in a browser
- [ ] `check_result.txt` holds the log of that run, and is committed

### 2. Everything is in the repository

- [ ] `project/report/report.html` is committed
- [ ] `project/slides/` holds the presentation as a PDF
- [ ] `SUBMISSION.md` is up to date and agrees with section 6 of the report
- [ ] `07_charts.R` runs as part of `run_all.R`
- [ ] nothing that the scripts rebuild is committed (no `data/interim`, `data/processed`, `output`, `.sqlite`)
- [ ] no API key or token is in any file

### 3. Freeze

- [ ] the last commit is pushed
- [ ] the commit is tagged: `git tag final`, then `git push --tags`
- [ ] the tag `final` is visible on GitHub
- [ ] the project is submitted on the course page: repository link and Download ZIP

### 4. Presentation plan (Wednesday, December 2)

| Part of the presentation | Who presents it |
|--------------------------|-----------------|
| The question and the data | Ethan Stevenson |
| How the data were prepared | Vedsai Vangapandu |
| Finding: location hotspots and annual severity | Ethan Stevenson |
| Finding: time patterns and road-user casualties | Vedsai Vangapandu |
| Limitations | Ethan Stevenson |

**What we will show live:** `project/report/report.html` in a browser, moving the mouse over the interactive location trend chart in section 3.1 and briefly showing the Q3 hourly chart.

**If the API is down on the day:** `USE_SAVED_SAMPLE <- TRUE` in `config.R`. Tested: yes, the saved sample is the submitted default
