CREATE TABLE IF NOT EXISTS Salesman (
    salesman_id TEXT PRIMARY KEY,
    name TEXT,
    city TEXT,
    comission REAL
);

INSERT INTO Salesman (salesman_id, name, city, comission) VALUES
("5001", "James Hoog", "New York", 0.15),
("5002", "Nail Knite", "Paris", 0.13),
("5005", "Pit Alex", "London", 0.11),
("5006", "Mc Lyon", "Paris", 0.14),
("5007", "Paul Adam", "Rome", 0.13),
("5003", "Lauson Hen", "San Jose", 0.12);

CREATE TABLE IF NOT EXISTS Customer (
    customer_id TEXT PRIMARY KEY,
    cust_name TEXT,
    city TEXT,
    grade INTEGER,
    salesman_id TEXT
);

INSERT INTO Customer (customer_id, cust_name, city, grade, salesman_id) VALUES
("3001", "Brad Guzan", "London", 100, "5005"),
("3002", "Nick Rimando", "New York", 200, "5001"),
("3005", "Graham Zusi", "California", 200, "5002"),
("3007", "Brad Davis", "New York", 200, "5001"),
("3009", "Geoff Cameron", "Berlin", 100, "5003"),
("3008", "Julian Green", "London", 300, "5002");

CREATE TABLE IF NOT EXISTS Orders (
    ord_no TEXT PRIMARY KEY,
    purch_amt REAL,
    ord_date TEXT,
    customer_id TEXT,
    salesman_id TEXT
);

INSERT INTO Orders (ord_no, purch_amt, ord_date, customer_id, salesman_id) VALUES
("70001", 150.5, "2012-10-05", "3005", "5002"),
("70009", 270.65, "2012-09-10", "3001", "5001"),
("70002", 65.26, "2012-10-05", "3002", "5003"),
("70004", 110.5, "2012-08-17", "3009", "5007"),
("70007", 948.5, "2012-09-10", "3005", "5005"),
("70005", 2400.6, "2012-07-27", "3007", "5006");

-- 1. Match each salesman with customers based on city
SELECT Customer.cust_name, Salesman.name, Salesman.city
FROM Customer
JOIN Salesman ON Customer.city = Salesman.city;

-- 2. Linking Customers to their salesman 
SELECT Customer.cust_name, Salesman.name
FROM Customer
JOIN Salesman ON Customer.salesman_id = Salesman.salesman_id;

-- 3. Fetching Orders with customer's city does not match with salesman's city
SELECT Orders.ord_no, Customer.cust_name, Salesman.name, Orders.customer_id, Orders.salesman_id
FROM Orders
JOIN Customer ON Orders.customer_id = Customer.customer_id
JOIN Salesman ON Orders.salesman_id = Salesman.salesman_id
WHERE Customer.city != Salesman.city;

-- 4. Fetching orders with customer names
SELECT Orders.ord_no, Customer.cust_name
FROM Orders
JOIN Customer ON Orders.customer_id = Customer.customer_id;

-- 5. Fetching Customers with grade
SELECT DISTINCT Customer.cust_name, Customer.grade
FROM Customer
WHERE Customer.grade IS NOT NULL AND Customer.grade != '';

-- 6. Customers with salesman commission is between 0.12 and 0.14
SELECT Customer.cust_name, Salesman.comission
FROM Customer
JOIN Salesman ON Customer.salesman_id = Salesman.salesman_id
WHERE Salesman.comission BETWEEN 0.12 AND 0.14;

-- 7. calculating commission for orders where customer grade is 200 and above 
SELECT Customer.cust_name, Salesman.comission, Orders.purch_amt,
(Salesman.comission * Orders.purch_amt) AS Comission_Amount
FROM Orders
JOIN Salesman ON Orders.salesman_id = Salesman.salesman_id
JOIN Customer ON Orders.customer_id = Customer.customer_id
WHERE Customer.grade >= 200;

-- 8. Orders with a Specific Date 
SELECT Orders.ord_no, Orders.ord_date, Customer.cust_name
FROM Orders
JOIN Customer ON Orders.customer_id = Customer.customer_id
WHERE Orders.ord_date = '2012-10-05';