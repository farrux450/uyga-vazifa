-- car
DROP TABLE IF EXISTS car;

CREATE TABLE car (
    id SERIAL PRIMARY KEY,
    model VARCHAR(50),
    year INT,
    color VARCHAR(30)
);

ALTER TABLE car ADD COLUMN price NUMERIC(10,2);

ALTER TABLE car DROP COLUMN color;

ALTER TABLE car RENAME COLUMN model TO car_model;

INSERT INTO car (car_model, year, price)
VALUES 
('Malibu', 2023, 28000.00),
('Spark', 2022, 15000.00),
('Cobalt', 2024, 20000.00);

SELECT * FROM car;

UPDATE car SET price = 29000 WHERE car_model = 'Malibu';

DELETE FROM car WHERE car_model = 'Spark';

-- fruit
DROP TABLE IF EXISTS fruit;

CREATE TABLE fruit (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50),
    color VARCHAR(30),
    quantity INT
);

ALTER TABLE fruit ADD COLUMN price NUMERIC(5,2);

ALTER TABLE fruit DROP COLUMN color;

ALTER TABLE fruit RENAME COLUMN name TO fruit_name;

INSERT INTO fruit (fruit_name, quantity, price)
VALUES
('Apple', 20, 1.50),
('Banana', 30, 0.90),
('Orange', 25, 1.20);

SELECT * FROM fruit;

UPDATE fruit SET price = 1.60 WHERE fruit_name = 'Apple';

DELETE FROM fruit WHERE fruit_name = 'Banana';

-- animal
DROP TABLE IF EXISTS animal;

CREATE TABLE animal (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50),
    species VARCHAR(30),
    age INT
);

ALTER TABLE animal ADD COLUMN weight NUMERIC(5,2);

ALTER TABLE animal DROP COLUMN species;

ALTER TABLE animal RENAME COLUMN name TO animal_name;

INSERT INTO animal (animal_name, age, weight)
VALUES
('Dog', 3, 12.5),
('Cat', 2, 4.2),
('Horse', 5, 350.0);

SELECT * FROM animal;

UPDATE animal SET weight = 13.0 WHERE animal_name = 'Dog';

DELETE FROM animal WHERE animal_name = 'Cat';