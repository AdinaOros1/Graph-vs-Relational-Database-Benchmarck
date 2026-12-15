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
-- Same idea as the k-hop query, plus a column that adds up the cost.
-- It goes to every friend at each step (all possible paths), so it needs a hop limit:
-- change p.hops < 4 to 5 or 6 to go further (6 takes about a minute; the best path needs 10 hops).
WITH RECURSIVE paths(id, hops, cost) AS (
    SELECT 5000, 0, 0                                    -- start: user 5000, 0 hops, cost 0
    UNION ALL
    SELECT f.friend_id, p.hops + 1, p.cost + f.distance  -- go to each friend, add the cost
    FROM paths p
    JOIN friends f ON f.user_id = p.id
    WHERE p.hops < 4                                     -- stop after 4 hops
)
SELECT MIN(cost) FROM paths WHERE id = 9999;             -- cheapest way to reach user 9999
