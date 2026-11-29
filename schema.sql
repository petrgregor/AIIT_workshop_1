-- OrderFlow database schema
-- Target database: PostgreSQL 16

CREATE TABLE suppliers (
    supplier_id INT PRIMARY KEY,
    name VARCHAR(120),
    country_code CHAR(2),
    active BOOLEAN
);

CREATE TABLE orders (
    order_id BIGINT PRIMARY KEY,
    supplier_id INT REFERENCES suppliers(supplier_id),
    order_date DATE,
    total_amount NUMERIC(12,2),
    status VARCHAR(20) -- 'OPEN', 'COMPLETED', 'CANCELLED'
);
