// Graph algorithms with Neo4j Graph Data Science (GDS)
// Run the statements one at a time

// 1. In-memory copy of the graph (recreate it after reloading the data)
CALL gds.graph.drop('social', false);

CALL gds.graph.project(
  'social',
  'User',
  { FRIENDS_WITH: { orientation: 'UNDIRECTED', properties: 'distance' } }
);

// Check: expect 10000 nodes and 99696 relationships
CALL gds.graph.list('social')
YIELD graphName, nodeCount, relationshipCount;

// 2. PageRank: top 10 most influential users and their number of friends
CALL gds.pageRank.stream('social')
YIELD nodeId, score
WITH gds.util.asNode(nodeId) AS person, score
RETURN person.id AS user,
       person.name AS name,
       COUNT { (person)-[:FRIENDS_WITH]-() } AS friends,
       round(score, 2) AS pageRank
ORDER BY pageRank DESC
LIMIT 10;

// 3. Dijkstra: cheapest path between user 5000 and user 9999 (weight = distance)
MATCH (source:User {id: 5000}), (target:User {id: 9999})
CALL gds.shortestPath.dijkstra.stream('social', {
  sourceNode: source,
  targetNode: target,
  relationshipWeightProperty: 'distance'
})
YIELD totalCost, nodeIds, path
RETURN [nodeId IN nodeIds | gds.util.asNode(nodeId).id] AS ids,
       [nodeId IN nodeIds | gds.util.asNode(nodeId).name] AS people,
       totalCost,
       path;

// 4. Fewest hops between the same users (ignores distance), for comparison
MATCH p = SHORTEST 1 (a:User {id: 5000})-[:FRIENDS_WITH]-+(b:User {id: 9999})
RETURN [n IN nodes(p) | n.id] AS ids, length(p) AS hops;
