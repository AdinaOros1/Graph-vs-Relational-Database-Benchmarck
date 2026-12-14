# Graph vs. Relational: a social network benchmark

Practical part of the report *"Graph databases and graph-theory algorithms
for managing interconnected data: a comparative analysis with the
relational model"* (ISBD, UNSTPB, 2026).

The same synthetic social network is stored in:

| System      | Model      | Structure                                  |
|-------------|------------|--------------------------------------------|
| PostgreSQL  | relational | tables `users`, `friendships`              |
| Neo4j       | graph      | nodes `(:User)`, relationships `[:FRIENDS_WITH]` |

Both systems answer the same questions (friends of friends at depth 1–5,
shortest path, simple aggregations) and the execution times are compared.

## Steps

1. **Generate the data**
   ```bash
   python3 generate_data.py
   ```
   Creates `users_10000.csv` and `friendships_10000.csv`.
   To make another size, change `N` at the top of the script (e.g. 1000 or 100000)
   and run it again; each size gets its own files.

2. Load the data into PostgreSQL – *coming next*
3. Load the data into Neo4j – *coming next*
4. Run the benchmark – *coming next*

## Requirements

- Python 3.9+
- PostgreSQL 19 (Postgres.app)
- Neo4j Desktop 2 (Neo4j 2026.11) with the Graph Data Science plugin
