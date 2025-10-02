# Query Performance Report

- Created index on sales.customer_id for faster join.
- Running total query uses window function instead of aggregation and self-join.
- Expected reduction in execution time vs baseline.
- Verify by EXPLAIN QUERY PLAN in SQLite or EXPLAIN ANALYZE in PostgreSQL.
