# IMDB Movies: SQL Analysis (PRSQ-01)

SQL project on an IMDB movie database, done as the DataMites CDA
capstone project with MySQL Workbench.

## Project
- Project: PRSQ-01-IMDB Movies
- Team ID: PTID-CDA-OCT-26-11138
- Student: Reem Koubeh
- Tool: MySQL Workbench
- Database: `project_movie_database` with two tables: `movies`
  (47 rows, 13 columns) and `directors` (2,349 rows, 5 columns),
  linked by `movies.director_id = directors.id`

## How I worked
I started with a schema check (DESCRIBE on both tables) before
writing any query, because the real structure is not always what the
project sheet says. Then I wrote the 13 queries one by one and ran
them in Workbench.

Under each query I added a supporting check: ranking queries got a
tie check (GROUP BY / HAVING), filtered queries got a count of
excluded rows, and joins got an orphan check with LEFT JOIN.

## Key results
| # | Question | Answer |
|---|---|---|
| 8 | 3 most popular movies | Jurassic World (418), Captain America: Civil War (198), Avatar (150) |
| 9 | 3 most bankable movies (highest revenue) | Avatar (2,787,965,087), Titanic (1,845,034,188), The Avengers (1,519,557,910) |
| 10 | Most awarded average vote since 2000-01-01 | 7.6 (shared by three movies) |
| 11 | Movies directed by Brenda Chapman | None: she is in the directors table (id 4801) but no movie references her id |
| 12 | Director with the most movies | Three-way tie at 3 movies: Gore Verbinski, Peter Jackson, Sam Raimi |
| 13 | Most bankable director | James Cameron, total revenue 4,632,999,275 from 2 movies |

## Notes on the data
- `release_date` is stored as TEXT, so the date filter in query 10
  uses `str_to_date(release_date, '%Y-%m-%d')`. A check confirmed
  0 rows were excluded by the condition.
- The join between the tables is complete: 0 orphan rows, and
  0 movies with `director_id = 0`.
- Where values tie at the top, the README and conclusions say so
  instead of just showing one row.

## Repository
- `queries/`: the SQL script with comments and supporting checks
- `documentation/`: the full project documentation
