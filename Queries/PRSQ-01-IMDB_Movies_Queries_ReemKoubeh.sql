-- =============================================
-- PRSQ-01 - IMDB Movies Database Analysis
-- MySQL Workbench
-- =============================================
-- [1] explore: list databases on this server
show databases;

-- [2] select the project schema
use project_movie_database;

-- [3] explore: list tables in the schema
show tables;

-- [4] explore: directors structure
describe directors;

-- [5] explore: movies structure
describe movies;

-- query 1 (a): get all data about movies
select * from movies;

-- query 2 (b): get all data about directors
select * from directors;

-- verification: true directors count (display was limited to 1000)
select count(*) as total_directors from directors;

-- verification for query 2: gender distribution (full table)
select gender, count(*) as cnt from directors group by gender;

-- verification for query 2: department distribution (full table)
select department, count(*) as cnt from directors group by department;

-- verification for query 2: empty names check
select count(*) as empty_names from directors where name is null or name = '';

-- query 3 (c): count all movies
select count(*) as total_movies from movies;

-- query 4 (d): find directors James Cameron, Luc Besson, John Woo
select * from directors
where name in ('James Cameron', 'Luc Besson', 'John Woo');

-- query 5 (e): find directors whose name starts with S
select * from directors
where name like 'S%';

-- support check : does the pattern match lowercase s too? (case behavior of like)
select count(*) as lowercase_s_matches
from directors
where name like 's%';

-- query 6 (f): count directors coded female (gender = 1)
select count(*) as female_directors
from directors
where gender = 1;

-- query 7 (g): name of the 10th female director in id order
select name
from directors
where gender = 1
order by id
limit 9, 1;

-- query 8 (h): top 3 movies by popularity
select title, popularity
from movies
order by popularity desc
limit 3;

-- check for query 8 (h): movies sharing the top-3 popularity values
select popularity, count(*) as cnt
from movies
where popularity in (418, 198, 150)
group by popularity;

-- query 9 (i): top 3 most bankable movies (bankable = highest revenue)
select title, budget, revenue
from movies
order by revenue desc
limit 3;

-- check for query 9 (i): no ties at the top-3 revenue values
select revenue, count(*) as cnt
from movies
where revenue in (2787965087, 1845034188, 1519557910)
group by revenue;

-- query 10 (j): highest average vote since january 1st, 2000
select title, vote_average, release_date
from movies
where str_to_date(release_date, '%Y-%m-%d') >= '2000-01-01'
order by vote_average desc
limit 1;

-- check for query 10 (j): top vote averages since 2000 and their counts
select vote_average, count(*) as cnt
from movies
where str_to_date(release_date, '%Y-%m-%d') >= '2000-01-01'
group by vote_average
order by vote_average desc
limit 3;

-- check for query 10 (j): rows excluded by the release date condition
select count(*) as excluded_rows
from movies
where str_to_date(release_date, '%Y-%m-%d') is null;

-- follow-up for query 10 (j): the three movies tied at the top vote average
select title, vote_average, release_date, vote_count
from movies
where str_to_date(release_date, '%Y-%m-%d') >= '2000-01-01'
  and vote_average = 7.6
order by vote_count desc;

-- query 11 (k): movies directed by brenda chapman
select m.title, m.release_date
from movies m
join directors d on d.id = m.director_id
where d.name = 'Brenda Chapman';

-- check for query 11 (k): how the name brenda chapman is stored in directors
select id, name, gender, department
from directors
where name like '%chapman%';

-- check for query 11 (k): movies linked to brenda chapman's id (4801)
select count(*) as movie_count
from movies
where director_id = 4801;

-- check for query 11 (k): movies with no director link (director_id = 0)
select count(*) as no_director_movies
from movies
where director_id = 0;

-- check for query 11 (k): movies whose director id has no match in directors
select count(*) as orphan_movies
from movies m
left join directors d on d.id = m.director_id
where d.id is null;

-- query 12 (l): the director with the most movies
select d.name, count(*) as movie_count
from movies m
join directors d on d.id = m.director_id
group by d.id, d.name
order by movie_count desc
limit 1;

-- check for query 12 (l): directors tied at the top movie count
select d.name, count(*) as movie_count
from movies m
join directors d on d.id = m.director_id
group by d.id, d.name
having count(*) = 3
order by d.name;

-- query 13 (m): the most bankable director (bankable = highest total revenue)
select d.name, sum(m.revenue) as total_revenue, count(*) as movie_count
from movies m
join directors d on d.id = m.director_id
group by d.id, d.name
order by total_revenue desc
limit 1;

-- check for query 13 (m): directors tied at the top total revenue
select d.name, sum(m.revenue) as total_revenue, count(*) as movie_count
from movies m
join directors d on d.id = m.director_id
group by d.id, d.name
having sum(m.revenue) = 4632999275
order by d.name;

-- check for query 13 (m): the movies behind james cameron's total
select m.title, m.revenue
from movies m
join directors d on d.id = m.director_id
where d.name = 'James Cameron'
order by m.revenue desc;


