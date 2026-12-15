// Benchmark: users reachable from user 5000 within k hops (k = 1..5)

MATCH (u:User {id: 5000})-[:FRIENDS_WITH*1..1]-(f)
WHERE f <> u
RETURN count(DISTINCT f);

MATCH (u:User {id: 5000})-[:FRIENDS_WITH*1..2]-(f)
WHERE f <> u
RETURN count(DISTINCT f);

MATCH (u:User {id: 5000})-[:FRIENDS_WITH*1..3]-(f)
WHERE f <> u
RETURN count(DISTINCT f);

MATCH (u:User {id: 5000})-[:FRIENDS_WITH*1..4]-(f)
WHERE f <> u
RETURN count(DISTINCT f);

MATCH (u:User {id: 5000})-[:FRIENDS_WITH*1..5]-(f)
WHERE f <> u
RETURN count(DISTINCT f);

// Visualize user 1 and his friends (Graph view)
MATCH (u:User {id: 1})-[r:FRIENDS_WITH]-(f) RETURN u, r, f;
