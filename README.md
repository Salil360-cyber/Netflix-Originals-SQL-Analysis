# Netflix Originals Data Analysis (MySQL)

SQL analysis of 584 Netflix Original titles and their genres: average IMDb score by genre, rankings inside each genre,
above-average titles, genre counts and release trends. Built with MySQL using `JOIN`, `GROUP BY`, `HAVING`, `ORDER BY`, `LIMIT`,
subqueries and window functions (`RANK`, `ROW_NUMBER`, `LAG`).

![Overview](docs/netflix_overview.png)

## Data

| File | Rows | Columns |
|---|---|---|
| `Netflix_Originals` | 584 | Title, GenreID, Runtime (minutes), IMDBScore, Language, Premiere_Date |
| `Genre_Details` | 19 | GenreID, Genre |

The two Excel files are in `data/raw/` exactly as received. `data/*.csv` are the cleaned versions loaded into MySQL.

### Data problems found and fixed (`scripts/clean_data.py`)

| Problem | How many | Fix |
|---|---|---|
| Excel turned the titles "22 July" and "15 August" into dates, and "1922" into a number | 3 titles | Restored as text |
| Trailing space in one title | 1 title | Trimmed |
| `Premiere_Date` mixed two formats. Text such as `21-08-2020` is correct (day-month-year). Real Excel dates have **day and month swapped**: 1 Nov 2019 was read as 11 Jan 2019 | 207 of 584 rows | Swapped back. Checked on known releases, e.g. *Drive* is 2019-11-01 and *Da 5 Bloods* is 2020-06-12 |
| Orphan genre IDs, duplicate titles, missing values, impossible scores or runtimes | none found | - |

The ten analysis questions do not use `Premiere_Date`, but the bonus release-year query would be wrong without the date fix.

## Answers to the 10 questions

Full outputs are in [`results/query_results.md`](results/query_results.md). Queries are in [`sql/04_analysis_queries.sql`](sql/04_analysis_queries.sql).

| # | Question | Answer |
|---|---|---|
| 1 | Average IMDb score per genre | 19 genres, from Concert Film 7.63 down to Mystery 5.13. Average of all titles: 6.27 |
| 2 | Genres with average above 7.5 | Only **Concert Film** (7.63, 6 titles) |
| 3 | Titles by IMDb score, high to low | Top: *David Attenborough: A Life on Our Planet* (9.0), then *Emicida: AmarElo* (8.6) and *Springsteen on Broadway* (8.5) |
| 4 | Top 10 longest by runtime | *The Irishman* is the longest (209 min); next is *Da 5 Bloods* (155 min). 10th is *Drive* (147 min) |
| 5 | Titles with genres | 584 rows, every title has a genre |
| 6 | Rank within each genre | `RANK() OVER (PARTITION BY genre ORDER BY score DESC)`. Equal scores share a rank |
| 7 | Titles above the overall average | **322 of 584 (55%)** score above 6.27 |
| 8 | Titles per genre | Documentary 159, Drama 105, Comedy 86, Thriller 48, Rom-Com 43 ... Supernatural 1 |
| 9 | Genres with more than 5 titles above 8.0 | Only **Documentary** (12 titles). Of the 16 titles above 8.0, 12 are documentaries |
| 10 | Top 3 genres by average score, with title counts | Concert Film 7.63 (6 titles), Historical 7.05 (2), Documentary 6.94 (159) |

### Reading Q10 carefully
Two of the top 3 genres have only 6 and 2 titles, so one or two good films decide their average. The bonus query B1 repeats
Q10 for genres with at least 10 titles: **Documentary 6.94 (159), Anime 6.67 (24), Biopic 6.44 (10)**. For a recommendation about
which genre to invest in, the second list is the safer one.

### Bonus analysis ([`sql/05_bonus_analysis.sql`](sql/05_bonus_analysis.sql))
- Titles per premiere year grew every year up to 2020: 30 in 2016, 67 in 2017, 98 in 2018, 125 in 2019, 183 in 2020 (2021 is a part-year, data ends October).
- Scores cluster in the middle: 64.7% of titles are between 5.0 and 6.9, only 2.9% (17 titles) reach 8.0.
- English is 420 of 584 titles (72%); Spanish (34) and Hindi (33) follow. Among languages with 10+ titles, English (6.39) and Spanish (6.31) score highest.
- Best title per genre (ROW_NUMBER), summary table per genre, and a titles-above-average-for-their-own-genre query are included.

## Project structure

```
data/raw/        Netflix_Originals.xlsx, Genre_Details.xlsx (as received)
data/            netflix_originals.csv, genre_details.csv (cleaned), cleaning_log.json
sql/             01_create_tables.sql   database, tables, keys and checks
                 02_insert_data.sql     the cleaned data as INSERT statements
                 03_data_checks.sql     10 checks, all should say PASS
                 04_analysis_queries.sql  the 10 questions from the brief
                 05_bonus_analysis.sql  7 extra questions
scripts/         clean_data.py, make_chart.py
results/         query_results.md
docs/            netflix_overview.png
```

## How to run (MySQL 8.0+ and MySQL Workbench)

1. Open Workbench, connect to your local server.
2. File -> Open SQL Script -> `sql/01_create_tables.sql` -> run with the lightning icon.
3. Same for `sql/02_insert_data.sql` (or import `data/*.csv` with Table Data Import Wizard).
4. Run `sql/03_data_checks.sql`: every result should say PASS.
5. Run `sql/04_analysis_queries.sql` and `sql/05_bonus_analysis.sql` one query at a time (select the query, press Ctrl+Enter).

Window functions (`RANK`, `ROW_NUMBER`, `LAG`) need MySQL 8.0 or newer. To rebuild the CSV files and the INSERT script from the raw
Excel files: `pip install pandas openpyxl` then `python scripts/clean_data.py`.

## Limits
- IMDb scores are a snapshot and the dataset has no vote counts, so a score of 8.4 from a few votes looks the same as one from thousands.
- Each title has one genre only (for example, *Springsteen on Broadway* is tagged Interviews), so genre results depend on that tagging.
- Several genres are tiny (1 to 10 titles): their averages move a lot with one title.
- Equal scores and runtimes are ordered alphabetically by title so results are repeatable; the order among ties can differ slightly between MySQL collations.
