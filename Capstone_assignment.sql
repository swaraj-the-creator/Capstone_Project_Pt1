CREATE TABLE IF NOT EXISTS Delivery_person(Delivery_person_id TEXT PRIMARY KEY, Delivery_person_name TEXT, city TEXT, Commission TEXT);

INSERT INTO  Delivery_person(Delivery_person_id,Delivery_person_name,city,Commission)VALUES 
('5001','James Hog','New York','0.15'),
('5002','Nail Kite','Paris','0.13'),
('5005','Pit blex','London','0.11'),
('5006','Mc Lon','Paris','0.14'),
('5007','Pal Adam','Rome','0.13'),
('5003','Lason Hen','San Jose','0.12');

CREATE TABLE IF NOT EXISTS Customer(customer_id TEXT ,customer_name TEXT PRIMARY KEY,city TEXT, grade TEXT,Delivery_person_id TEXT);

INSERT INTO  Customer(customer_id,customer_name,city,grade,Delivery_person_id)VALUES 
('3002','Nick Rimano','New York','100','5001'),
('3007','Bad Davis','New York','200','5001'),
('3005','Graham Bell','California','200','5002'),
('3008','Julli Green','London','300','5002'),
('3004','Faban Johnson','Paris','300','5006'),
('3009','Geoff Camero','berlin','100','5003'),
('3003','Josy Altidor','moscow','200','5007'),
('3001','Brad Guza','london','679','5005');

CREATE TABLE IF NOT EXISTS Orders(
order_no TEXT PRIMARY KEY,
purch_amt TEXT,
order_date TEXT,
customer_id TEXT,
Delivery_person_id TEXT
);
INSERT INTO Orders(order_no,purch_amt,order_date,customer_id,Delivery_person_id)
VALUES
('70001','150.5','05-10-2012','3005','5002'),
('70009','270.65','10-09-2026','3001','5001'),
('70002','65.26','05-10-2012','3002','5003'),
('70004','110.5','17-08-2024','3009','5007'),
('70007','948.5','10-09-2026','3005','5005'),
('70005','2400.6','15-08-2015','3007','5006');

SELECT Customer.customer_name, Delivery_person.Delivery_person_name, Delivery_person.city FROM Customer JOIN Delivery_person ON Customer.city = Delivery_person.city;

SELECT Customer.customer_name, Delivery_person.Delivery_person_name FROM Customer JOIN Delivery_person ON Customer.Delivery_person_id = Delivery_person.Delivery_person_id;

SELECT Orders.order_no, Customer.customer_name, Orders.customer_id, Orders.Delivery_person_id
FROM Orders
JOIN Customer ON Orders.customer_id = Customer.customer_id
JOIN Delivery_person ON Orders.Delivery_person_id = Delivery_person.Delivery_person_id
WHERE Customer.city <> Delivery_person.city;

SELECT Orders.order_no, Customer.customer_name
FROM Orders
JOIN Customer ON Orders.customer_id = Customer.customer_id;

SELECT Customer.customer_name AS "Customer", Customer.grade AS "Grade"
FROM Orders
JOIN Delivery_person ON Orders.Delivery_person_id = Delivery_person.Delivery_person_id
JOIN Customer ON Orders.customer_id = Customer.customer_id
WHERE Customer.grade IS NOT NULL;

SELECT Customer.customer_name AS "Customer",
Customer.city AS "City",
Delivery_person.Delivery_person_name AS "Delivery_person",
Delivery_person.commission
FROM Customer
JOIN Delivery_person ON Customer.Delivery_person_id = Delivery_person.Delivery_person_id
WHERE Delivery_person.commission BETWEEN 0.12 AND 0.14;

SELECT Orders.order_no, Customer.customer_name, Delivery_person.commission AS "Commission%",
Orders.purch_amt * Delivery_person.commission AS "Commission"
FROM Orders
JOIN Delivery_person ON Orders.Delivery_person_id = Delivery_person.Delivery_person_id
JOIN Customer ON Orders.customer_id = Customer.customer_id
WHERE Customer.grade >= 200;

SELECT *
FROM Customer
JOIN Orders ON Customer.customer_id = Orders.customer_id
WHERE Orders.order_date = '05-10-2012';