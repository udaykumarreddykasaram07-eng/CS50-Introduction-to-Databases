# From the Deep:AquaByte Distributed Database Design

## Random Partitioning

Random partitioning distributes observations evenly across all boats because each observation is assigned to a boat at random. This ensures no single boat becomes overloaded, even if most data is collected during a specific time (e.g., midnight). However, this approach makes it difficult to query by time range — a researcher must scan all boats to find observations between midnight and 1am, which is inefficient. While simple to implement, it sacrifices performance for load balancing.

## Partitioning by Hour

Partitioning by hour assigns observations to boats based on the time of day (Boat A: 0–7, Boat B: 8–15, Boat C: 16–23). This matches the observed pattern (most data at midnight → goes to Boat A), making queries by time range very efficient (e.g., all midnight data is on Boat A). However, this creates a hotspot — Boat A will be overloaded during peak hours, while Boats B and C may be underutilized. It’s fast for common queries but scales poorly if load increases.

## Partitioning by Hash Value

Partitioning by hash value uses a consistent function to map timestamps to a range (0–1499), then assigns them to boats based on the hash range (Boat A: 0–499, Boat B: 500–999, Boat C: 1000–1499). This ensures even distribution across boats, regardless of when observations are collected. Queries for a specific observation (by exact timestamp) can be routed to one boat (since hash is deterministic), but queries for a time range require scanning all boats — similar to random partitioning. It balances load well but complicates time-based queries.


