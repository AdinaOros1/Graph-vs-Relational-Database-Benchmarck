// Load the social network into Neo4j (CSV files must be in the instance Import folder)
// After reloading, recreate the GDS projection (see algorithms_neo4j.cypher)

MATCH (n) DETACH DELETE n; 

LOAD CSV WITH HEADERS FROM 'file:///users_10000.csv' AS row
CREATE (:User {id: toInteger(row.id), name: row.name, city: row.city , age: toInteger(row.age)});
CREATE CONSTRAINT user_id IF NOT EXISTS FOR (u:User) REQUIRE u.id IS UNIQUE;


LOAD CSV WITH HEADERS FROM 'file:///friendships_10000.csv' AS row
MATCH (a:User {id: toInteger(row.user_id)})
MATCH (b:User {id: toInteger(row.friend_id)})
CREATE (a)-[:FRIENDS_WITH {since: toInteger(row.since), messages: toInteger(row.messages), distance: toInteger(row.distance)}]->(b);
