CREATE TABLE ipl_player (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    team VARCHAR(50),
    role VARCHAR(50),
    runs_scored INT CHECK (runs_scored >= 0),
    wickets INT CHECK (wickets >= 0),
    price INT
);


ALTER TABLE ipl_player
ADD COLUMN nickname VARCHAR(50);

INSERT INTO ipl_player(name, team, role, runs_scored, wickets, price, nickname) VALUES(
'Virat Kohli', 'RCB', 'Batsman', 741, 0, 210000000, 'King Kohli'),

('Rohit Sharma', 'MI', 'Batsman', 417, 0, 160000000, 'Hitman'),

('Jasprit Bumrah', 'MI', 'Bowler', 0, 20, 180000000, 'Boom Boom'),

('MS Dhoni', 'CSK', 'Wicket Keeper', 161, 0, 120000000, 'Thala'),

('Ravindra Jadeja', 'CSK', 'All-Rounder', 267, 13, 160000000, 'Sir Jadeja'),

('Andre Russell', 'KKR', 'All-Rounder', 222, 15, 120000000, 'Dre Russ'),

('Sunil Narine', 'KKR', 'All-Rounder', 488, 17, 120000000, 'Mystery Spinner'),

('KL Rahul', 'DC', 'Wicket Keeper', 520, 0, 140000000, 'KL'),

('Rishabh Pant', 'LSG', 'Wicket Keeper', 446, 0, 270000000, 'RP17'),

('Yuzvendra Chahal', 'PBKS', 'Bowler', 0, 18, 180000000, 'Yuzi'
);


SELECT * FROM ipl_player;

SELECT name, team, role FROM ipl_player;

-- where clause --

SELECT name FROM ipl_player WHERE team = 'RCB';

-- conditional checking and logical operator

SELECT * FROM ipl_player WHERE price > 120000000;

SELECT * FROM ipl_player WHERE wickets >= 10 AND team = 'CSK';

SELECT * FROM ipl_player WHERE runs_scored > 1000 OR role = 'All-Rounder';

-- regex pattern matching
SELECT * FROM ipl_player WHERE name LIKE '__s%'; -- case sensitive

SELECT * FROM ipl_player WHERE name ILIKE '__S%';   -- case Insensitive

SELECT * FROM ipl_player WHERE team IN ('KKR', 'RCB', 'MI');

SELECT * FROM ipl_player WHERE price BETWEEN 180000000 AND 300000000;

-- sorting

SELECT team, name, price FROM ipl_player
ORDER BY price DESC;


-- multi level sorting


SELECT team, name, price FROM ipl_player
ORDER BY team ASC, price DESC;


-- pagination

SELECT name, price FROM ipl_player
ORDER BY price DESC
LIMIT 5;


SELECT name, price FROM ipl_player
ORDER BY price DESC
LIMIT 5 OFFSET (page - 1) * LIMIT


-- page 1 (page - 1) * 15 = 0
-- page 2 (page - 1) * 15 = 15
-- page 3 (page - 1) * 15 = 30


-- modifying data in runtime
SELECT name , price, (price * 4) AS price_in_billion FROM ipl_player


-- how to get distinct values

SELECT distinct role FROM ipl_player;


CREATE TABLE menu(
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    category VARCHAR(100),
    price INT NOT NULL,
    is_available BOOLEAN DEFAULT true
)


INSERT INTO menu (name, category, price) values(
'chai', 'bevrages', 10),
('chicken', 'non-veg', 300),
('momo', 'fast-food', 60),
('rajma', 'veg', 40)


SELECT * FROM menu

UPDATE menu
SET price = 20
WHERE id = 1;

--imp note dont run delete query without where cluase
-- and always dry run

DELETE FROM menu
WHERE id = 3;





CREATE TABLE watches(
    id SERIAL PRIMARY KEY,
    brand VARCHAR(100),
    model VARCHAR(100),
    unit_sold INT,
    price_per_unit DECIMAL(10, 2),
    sale_date DATE
);


ALTER TABLE watches
ADD COLUMN city VARCHAR(100)


INSERT INTO watches (
    brand,
    model,
    city,
    unit_sold,
    price_per_unit,
    sale_date
)
VALUES
('Rolex', 'Submariner', 'Mumbai', 15, 8999.99, '2025-01-10'),
('Rolex', 'Datejust', 'Delhi', 12, 7499.50, '2025-01-15'),
('Omega', 'Speedmaster', 'Bangalore', 20, 6200.00, '2025-02-05'),
('Omega', 'Seamaster', 'Chennai', 18, 5800.75, '2025-02-12'),
('Casio', 'G-Shock', 'Hyderabad', 100, 120.99, '2025-03-01'),
('Casio', 'Edifice', 'Pune', 65, 199.50, '2025-03-08'),
('Titan', 'Neo', 'Mumbai', 80, 89.99, '2025-04-10'),
('Titan', 'Edge', 'Delhi', 45, 150.00, '2025-04-15'),
('Fossil', 'Grant', 'Bangalore', 35, 175.99, '2025-05-01'),
('Fossil', 'Machine', 'Chennai', 28, 220.50, '2025-05-10'),
('Apple', 'Watch Series 10', 'Hyderabad', 55, 499.99, '2025-05-20'),
('Samsung', 'Galaxy Watch 7', 'Pune', 48, 399.99, '2025-05-25'),
('Timex', 'Expedition', 'Kolkata', 40, 99.99, '2025-06-01'),
('Citizen', 'Eco-Drive', 'Jaipur', 22, 350.75, '2025-06-05'),
('Seiko', 'Presage', 'Lucknow', 30, 450.00, '2025-06-10'),
('Titan', 'Neo', 'Kolkata', 75, 89.99, '2025-06-15'),
('Casio', 'G-Shock', 'Delhi', 90, 120.99, '2025-06-18'),
('Apple', 'Watch Series 10', 'Mumbai', 60, 499.99, '2025-06-20'),
('Samsung', 'Galaxy Watch 7', 'Bangalore', 52, 399.99, '2025-06-22'),
('Rolex', 'Submariner', 'Hyderabad', 10, 8999.99, '2025-06-25');


SELECT * FROM watches;


-- aggregation query

SELECT COUNT(*) FROM watches;

SELECT SUM(unit_sold * price_per_unit) AS total_revenue FROM watches;

SELECT AVG(price_per_unit) AS avg_price_per_unit FROM watches;

SELECT MIN(price_per_unit) AS min_price_per_unit FROM watches;

SELECT MAX(price_per_unit) AS max_price_per_unit FROM watches;


-- group by

SELECT brand, SUM(unit_sold * price_per_unit) AS total_unit_sold FROM watches
GROUP BY brand;


SELECT brand, MIN(price_per_unit) AS min_price FROM watches
GROUP BY brand
ORDER BY min_price DESC;

SELECT brand, MAX(price_per_unit) AS min_price FROM watches
GROUP BY brand
ORDER BY min_price DESC;


SELECT city, SUM(unit_sold * price_per_unit) AS total_revenue FROM watches
GROUP BY city
ORDER BY total_revenue DESC;


SELECT city, brand, SUM(unit_sold) AS units FROM watches
GROUP BY city, brand

SELECT city, brand, SUM(unit_sold) AS units FROM watches
GROUP BY city, brand
HAVING SUM(unit_sold) < 40;

SELECT city, brand, SUM(unit_sold) AS units FROM watches
GROUP BY city, brand
HAVING SUM(unit_sold) <  50 AND city = 'Mumbai'


