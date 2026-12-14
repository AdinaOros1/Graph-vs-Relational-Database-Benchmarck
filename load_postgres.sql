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

