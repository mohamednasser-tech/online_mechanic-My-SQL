create database online_mechanic;

CREATE TABLE Car (
    car_id INT PRIMARY KEY,
    car_model VARCHAR(50),
    brand VARCHAR(50)
    
);

CREATE TABLE Mechanic (
    mechanic_id INT PRIMARY KEY,
    name VARCHAR(50),
    phone VARCHAR(11),
    mechanic_major VARCHAR(50),
	email VARCHAR(100),
    national_id VARCHAR(20) UNIQUE
);

CREATE TABLE Customer (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    phone CHAR(11),
    email VARCHAR(100),
    national_id BIGINT
);

CREATE TABLE Book (
    car_id INT,
    customer_id INT,
    mechanic_id INT,
    service_date DATE NOT NULL,
    rate INT,
    payment DECIMAL(10,2),
    PRIMARY KEY (car_id, customer_id, mechanic_id, service_date),
    FOREIGN KEY (car_id) REFERENCES Car(car_id),
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
    FOREIGN KEY (mechanic_id) REFERENCES Mechanic(mechanic_id)
);


CREATE TABLE Customer_Phone (
    phone_id INT PRIMARY KEY,
    customer_id INT,
    phone_number VARCHAR(15),
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
    UNIQUE (customer_id, phone_number)
);


INSERT INTO Car (car_id, car_model, brand) VALUES
(1, 'Toyota', 'Toyota'),
(2, 'Honda', 'Honda'),
(3, 'Nissan', 'Nissan'),
(4, 'Toyota Yaris', 'Toyota');

INSERT INTO Mechanic (mechanic_id, name, phone, mechanic_major, email, national_id) VALUES
(1, 'Ali Ahmed', '1011111111', 'Engine Repair', 'ali@gmail.com', '5410254165'),
(2, 'Sara Mohamed', '1022222222', 'Electrical', 'sara@gmail.com', '8964513112'),
(3, 'Mohamed Ali', '1213546484', 'Mechanic', 'mohamed@gmail.com', '2864513202');

INSERT INTO Customer (customer_id, name, national_id, email) VALUES
(101, 'Ahmed Ali', '29901010123', 'ahmed@gmail.com'),
(102, 'Mona Adel', '29802020234', 'mona@yahoo.com'),
(103, 'Selim Mohamed', '15155523525', 'selim@gmail.com'),
(104, 'Tara Eid', '29802020456', 'tara@gmail.com');

INSERT INTO Customer_Phone (phone_id,customer_id, phone_number) VALUES
(1,'101', '1012345678'),
(2,'101', '1234567899'),
(3,'102', '1098765432'),
(4,'103', '1122334455'),
(5,'104', '1012456780'),
(6,'104', '1213145678');


SELECT * FROM Customer;

SELECT name, phone FROM Mechanic WHERE mechanic_major = 'Electrical';

UPDATE Mechanic 
SET phone = '01099999999'
WHERE mechanic_id = 2;

DELETE FROM Book 
WHERE car_id = 2;

DELETE FROM Car 
WHERE car_id = 2;

SELECT AVG(rate) AS average_rating 
FROM Book;

SELECT name, phone FROM Customer
WHERE customer_id IN (
    SELECT customer_id FROM Book WHERE rate = (SELECT MAX(rate) FROM Book)
);


SELECT 
  b.car_id, 
  c.car_model, 
  cu.name AS customer_name, 
  m.name AS mechanic_name, 
  b.rate, 
  b.payment
FROM 
  Book b
INNER JOIN Car c ON b.car_id = c.car_id
INNER JOIN Customer cu ON b.customer_id = cu.customer_id
INNER JOIN Mechanic m ON b.mechanic_id = m.mechanic_id;