-- Optional sample data for local PostgreSQL 16 testing
-- Note: supplier_id 101 and 107 intentionally share the same name; supplier_id 106 is inactive.

INSERT INTO suppliers (supplier_id, name, country_code, active) VALUES
    (101, 'KovoTech Morava s.r.o.', 'CZ', TRUE),
    (102, 'AluParts Brno a.s.', 'CZ', TRUE),
    (103, 'Silesia Fasteners s.r.o.', 'CZ', TRUE),
    (104, 'Bavaria Hydraulics GmbH', 'DE', TRUE),
    (105, 'Danube Logistics s.r.o.', 'SK', TRUE),
    (106, 'OldVendor Trading s.r.o.', 'CZ', FALSE),
    (107, 'KovoTech Morava s.r.o.', 'SK', TRUE);
