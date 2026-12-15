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

create view friends as select user_id, friend_id from friendships union all select friend_id as user_id, user_id as friend_id from friendships; --view to find the friends of every user

SELECT COUNT(*) FROM friends WHERE user_id = 1;

SELECT COUNT(*) FROM friends WHERE user_id = 5000;

SELECT COUNT(DISTINCT f2.friend_id)
FROM friends f1
JOIN friends f2 ON f1.friend_id = f2.user_id
WHERE f1.user_id = 5000 AND f2.friend_id <> 5000;

WITH RECURSIVE reach(id, depth) AS (
    SELECT 5000, 0                         -- start: user 5000, at level 0
    UNION
    SELECT f.friend_id, r.depth + 1        -- next level: the friends of everyone found so far
    FROM reach r
    JOIN friends f ON f.user_id = r.id
    WHERE r.depth < 5                      -- stop after 3 steps
)
SELECT COUNT(DISTINCT id) FROM reach WHERE id <> 5000;

