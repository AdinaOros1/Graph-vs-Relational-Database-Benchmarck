-- Graph algorithms in PostgreSQL (no native support, plain SQL only)
-- Run from the project folder: psql -d social_network -f algorithms_postgres.sql
\timing on

-- 1. Top 10 users by number of friends (compare with Neo4j PageRank)
SELECT user_id, COUNT(*) AS friends_count
FROM friends
GROUP BY user_id
ORDER BY friends_count DESC
LIMIT 10;

-- 2. Cheapest path from user 5000 to user 9999 in plain SQL
-- Enumerates ALL paths up to N hops and keeps the cheapest one.
-- Change the limit in cardinality(p.path) <= 4 to try 5 or 6 hops
-- (6 hops takes about a minute; the optimal path needs 10 hops).
WITH RECURSIVE edges AS (
    SELECT user_id AS a, friend_id AS b, distance FROM friendships
    UNION ALL
    SELECT friend_id, user_id, distance FROM friendships
),
paths(id, path, cost) AS (
    SELECT 5000, ARRAY[5000], 0
    UNION ALL
    SELECT e.b, p.path || e.b, p.cost + e.distance
    FROM paths p
    JOIN edges e ON e.a = p.id
    WHERE e.b <> ALL(p.path)
      AND cardinality(p.path) <= 4
)
SELECT path, cost
FROM paths
WHERE id = 9999
ORDER BY cost
LIMIT 1;
