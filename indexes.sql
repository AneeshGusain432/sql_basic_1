CREATE TABLE marks(
    id SERIAL PRIMARY KEY,
    name TEXT,
    marks INT NOT NULL
);

INSERT INTO marks (name, marks)
SELECT
    substr(
        translate(
            md5(random()::text || gs::text),
            'abcdefghijklmnopqrstuvwxyz',
            'ABCDEFGHIJKLMNOPQRSTUVWXYZ'
        ),
        1,
        12
    ) AS name,
    floor(random() * 100 + 1)::int AS marks

FROM generate_series(1, 1000000) AS gs;


SELECT * FROM marks;


EXPLAIN ANALYZE SELECT * FROM marks where name = 'eren';

CREATE INDEX idx_name ON marks(name);


CREATE INDEX idx_name ON marks(name) INCLUDE(marks)

DROP INDEX idx_name;
