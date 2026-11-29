-- Slow and buggy legacy query to review (OrderFlow monthly report)
-- Target database: PostgreSQL 16

SELECT s.name, SUM(o.total_amount)
FROM suppliers s, orders o
WHERE YEAR(o.order_date) = 2026
  AND o.status <> 'CANCELLED'
GROUP BY s.name;
