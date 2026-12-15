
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

