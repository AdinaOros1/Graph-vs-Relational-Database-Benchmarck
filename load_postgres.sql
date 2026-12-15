-- Load the social network into PostgreSQL
-- Run from the project folder: psql -d social_network -f load_postgres.sql

DROP VIEW IF EXISTS friends;
DROP TABLE IF EXISTS friendships;
DROP TABLE IF EXISTS users;

create table users
(id int primary key ,
name varchar,
city varchar,
age int);

create table friendships
(primary key(user_id, friend_id),
user_id int references users(id),
friend_id int references users(id),
since int,
messages int,
distance int);

\copy users FROM 'users_10000.csv' CSV HEADER
\copy friendships FROM 'friendships_10000.csv' CSV HEADER

create index idx_friendships_friend_id on friendships (friend_id);

create view friends as select user_id, friend_id, distance from friendships union all select friend_id as user_id, user_id as friend_id, distance from friendships; --view to find the friends of every user (with the cost of each friendship)

-- Check: expect 10000 users and 49848 friendships
SELECT COUNT(*) FROM users;
SELECT COUNT(*) FROM friendships;
