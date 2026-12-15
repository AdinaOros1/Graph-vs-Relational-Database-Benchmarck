-- Benchmark: users reachable from user 5000 within k hops (k = 1..5)
-- Each query runs 5 times (\watch); ignore the first run, take the median
\timing on

--k=1
WITH RECURSIVE reach(id, depth) AS (
    SELECT 5000, 0
    UNION
    SELECT f.friend_id, r.depth + 1
    FROM reach r
    JOIN friends f ON f.user_id = r.id
    WHERE r.depth < 1
)
SELECT COUNT(DISTINCT id) FROM reach WHERE id <> 5000 \watch i=1 c=5

--k=2
WITH RECURSIVE reach(id, depth) AS (
    SELECT 5000, 0
    UNION
    SELECT f.friend_id, r.depth + 1
    FROM reach r
    JOIN friends f ON f.user_id = r.id
    WHERE r.depth < 2
)
SELECT COUNT(DISTINCT id) FROM reach WHERE id <> 5000 \watch i=1 c=5


--k=3
WITH RECURSIVE reach(id, depth) AS (
    SELECT 5000, 0
    UNION
    SELECT f.friend_id, r.depth + 1
    FROM reach r
    JOIN friends f ON f.user_id = r.id
    WHERE r.depth < 3
)
SELECT COUNT(DISTINCT id) FROM reach WHERE id <> 5000 \watch i=1 c=5


--k=4
WITH RECURSIVE reach(id, depth) AS (
    SELECT 5000, 0
    UNION
    SELECT f.friend_id, r.depth + 1
    FROM reach r
    JOIN friends f ON f.user_id = r.id
    WHERE r.depth < 4
)
SELECT COUNT(DISTINCT id) FROM reach WHERE id <> 5000 \watch i=1 c=5


--k=5
WITH RECURSIVE reach(id, depth) AS (
    SELECT 5000, 0
    UNION
    SELECT f.friend_id, r.depth + 1
    FROM reach r
    JOIN friends f ON f.user_id = r.id
    WHERE r.depth < 5
)
SELECT COUNT(DISTINCT id) FROM reach WHERE id <> 5000 \watch i=1 c=5
