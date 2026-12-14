# IMDB Movies — SQL Analysis (PRSQ-01)

SQL analysis of an IMDB movie database, completed as the DataMites CDA
capstone project using MySQL Workbench.

## Project Overview
- **Project:** PRSQ-01 – IMDB Movies
- **Team ID:** PTID-CDA-OCT-26-11138
- **Student:** Reem Koubeh
- **Tool:** MySQL Workbench
- **Database:** `project_movie_database` — 2 tables: `movies`
  (47 rows × 13 columns) and `directors` (2,349 rows × 5 columns),
  linked by `movies.director_id = directors.id`

## Approach
1. **Data exploration & quality audit** — DESCRIBE both tables to
   verify the actual schema before any query, and check for data traps
   (e.g., release_date stored as TEXT).
2. **13 SQL queries** answering the project sheet questions — SELECT,
   WHERE, IN, LIKE, COUNT, GROUP BY, HAVING, JOIN, ORDER BY + LIMIT,
   str_to_date.
3. **Supporting checks under every query** — ranking queries verified
   for ties, filtered queries for silently excluded rows, joins for
   orphan rows. Every reported number can be read directly from an
   executed result.

## Key Verified Findings
| # | Question | Answer |
|---|---|---|
| 8 | 3 most popular movies | Jurassic World (418), Captain America: Civil War (198), Avatar (150) |
| 9 | 3 most bankable movies (highest revenue) | Avatar (2,787,965,087), Titanic (1,845,034,188), The Avengers (1,519,557,910) |
| 10 | Most awarded average vote since 2000-01-01 | 7.6 — shared by three movies |
| 11 | Movies directed by Brenda Chapman | None — exists in directors (id 4801) but no movie references her id |
| 12 | Director with the most movies | Three-way tie at 3 movies: Gore Verbinski, Peter Jackson, Sam Raimi |
| 13 | Most bankable director | James Cameron — total revenue 4,632,999,275 from 2 movies |

## Data Quality Notes
- `release_date` is TEXT → date filtering applied with
  `str_to_date(release_date, '%Y-%m-%d')`; a check confirmed 0 rows
  excluded by the condition.
- The join between the two tables is complete: 0 orphan rows, and
  0 movies with `director_id = 0`.
- Ties are detected and reported explicitly (GROUP BY / HAVING checks)
  instead of relying on LIMIT alone.

## Repository Structure
- `queries/` — full SQL script with comments and supporting checks
- `documentation/` — full project documentation (Word/PDF)
