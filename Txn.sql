CREATE TABLE accounts (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    balance INT
);

INSERT INTO accounts(name, balance)
VALUES('aneesh', 1000), ('shruti', 1000);



BEGIN;

UPDATE accounts
SET balance = balance - 100
WHERE name = 'aneesh';

UPDATE accounts
SET balance = balance + 100
WHERE name = 'shruti';

COMMIT;

SELECT * FROM accounts;