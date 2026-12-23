/*
UNNORMALIZED FORM (UNF) (0:16-0:44)
Creates the BookStore database and a single BookOrders table without a primary key,
causing repeated customer and book data across rows.
*/

CREATE DATABASE IF NOT EXISTS BookStore;
USE BookStore;
DROP TABLE IF EXISTS BookOrders;
CREATE TABLE BookOrders (
order_id INT,
customer_name VARCHAR(255),
customer_email VARCHAR(255),
customer_address VARCHAR(255),
book_isbn VARCHAR(255),
book_title VARCHAR(255),
book_author VARCHAR(255),
order_date DATE,
quantity INT,
book_price DECIMAL(10, 2),
total_price DECIMAL(10, 2)
);

INSERT INTO BookOrders VALUES
(1, "John Smith", "john@example.com", "123 Elm St", "978-0061120084", "To Kill a Mockingbird", "Harper Lee", "2023-01-15", 1, 12.99, 12.99),
(2, "Jane Doe", "jane@example.com", "456 Oak St", "978-0451524935", "1984", "George Orwell", "2023-01-16", 2, 9.99, 19.98),
(3, "John Smith", "john@example.com", "123 Elm St", "978-0743273565", "The Great Gatsby", "F. Scott Fitzgerald", "2023-01-17", 1, 14.99, 14.99),
(4, "Alice Johnson", "alice@example.com", "789 Pine St", "978-0061120084", "To Kill a Mockingbird", "Harper Lee", "2023-01-18", 3, 12.99, 38.97);

/*
2. FIRST NORMAL FORM (1NF) (8:35-9:45)
Adds a composite primary key (order_id, book_isbn) so each row is uniquely identified.
*/
DROP TABLE IF EXISTS BookOrders_1NF;
CREATE TABLE BookOrders_1NF (
order_id INT,
customer_name VARCHAR(255),
customer_email VARCHAR(255),
customer_address VARCHAR(255),
book_isbn VARCHAR(255),
book_title VARCHAR(255),
book_author VARCHAR(255),
order_date DATE,
quantity INT,
book_price DECIMAL(10, 2),
total_price DECIMAL(10, 2),
PRIMARY KEY (order_id, book_isbn)
);

INSERT INTO BookOrders_1NF
SELECT * FROM BookOrders;

/*
3. SECOND NORMAL FORM (2NF) (12:55-14:25)
Removes partial dependencies by separating order/customer fields (Orders_2NF)
and book fields (Books_2NF) from fields tied to both keys (OrderItems_2NF).
*/
DROP TABLE IF EXISTS OrderItems_2NF;
DROP TABLE IF EXISTS Orders_2NF;
DROP TABLE IF EXISTS Books_2NF;

CREATE TABLE Orders_2NF (
order_id INT PRIMARY KEY,
customer_name VARCHAR(255),
customer_email VARCHAR(255),
customer_address VARCHAR(255),
order_date DATE
);

CREATE TABLE Books_2NF (
book_isbn VARCHAR(255) PRIMARY KEY,
book_title VARCHAR(255),
book_author VARCHAR(255),
book_price DECIMAL(10, 2)
);

CREATE TABLE OrderItems_2NF (
order_id INT,
book_isbn VARCHAR(255),
quantity INT,
total_price DECIMAL(10, 2),
PRIMARY KEY (order_id, book_isbn),
FOREIGN KEY (order_id) REFERENCES Orders_2NF(order_id),
FOREIGN KEY (book_isbn) REFERENCES Books_2NF(book_isbn)
);

INSERT INTO Orders_2NF (order_id, customer_name, customer_email, customer_address, order_date)
SELECT DISTINCT order_id, customer_name, customer_email, customer_address, order_date
FROM BookOrders;

INSERT INTO Books_2NF (book_isbn, book_title, book_author, book_price)
SELECT DISTINCT book_isbn, book_title, book_author, book_price
FROM BookOrders;

INSERT INTO OrderItems_2NF (order_id, book_isbn, quantity, total_price)
SELECT order_id, book_isbn, quantity, total_price
FROM BookOrders;

/*
4. THIRD NORMAL FORM (3NF) (15:46-19:09)
Removes transitive dependencies by moving customer details into Customers_3NF
and dropping total_price from OrderItems_3NF since it derives from quantity and book_price.
*/
DROP TABLE IF EXISTS OrderItems_3NF;
DROP TABLE IF EXISTS Orders_3NF;
DROP TABLE IF EXISTS Books_3NF;
DROP TABLE IF EXISTS Customers_3NF;

CREATE TABLE Customers_3NF (
customer_id INT PRIMARY KEY AUTO_INCREMENT,
customer_name VARCHAR(255),
customer_email VARCHAR(255),
customer_address VARCHAR(255)
);

CREATE TABLE Orders_3NF (
order_id INT PRIMARY KEY,
customer_id INT,
order_date DATE,
FOREIGN KEY (customer_id) REFERENCES Customers_3NF(customer_id)
);

CREATE TABLE Books_3NF (
book_isbn VARCHAR(255) PRIMARY KEY,
book_title VARCHAR(255),
book_author VARCHAR(255),
book_price DECIMAL(10, 2)
);

CREATE TABLE OrderItems_3NF (
order_id INT,
book_isbn VARCHAR(255),
quantity INT,
PRIMARY KEY (order_id, book_isbn),
FOREIGN KEY (order_id) REFERENCES Orders_3NF(order_id),
FOREIGN KEY (book_isbn) REFERENCES Books_3NF(book_isbn)
);

INSERT INTO Customers_3NF (customer_name, customer_email, customer_address)
SELECT DISTINCT customer_name, customer_email, customer_address
FROM BookOrders;

INSERT INTO Orders_3NF (order_id, customer_id, order_date)
SELECT DISTINCT bo.order_id, c.customer_id, bo.order_date
FROM BookOrders bo
JOIN Customers_3NF c
ON bo.customer_name = c.customer_name
AND bo.customer_email = c.customer_email
AND bo.customer_address = c.customer_address;

INSERT INTO Books_3NF (book_isbn, book_title, book_author, book_price)
SELECT DISTINCT book_isbn, book_title, book_author, book_price
FROM BookOrders;

INSERT INTO OrderItems_3NF (order_id, book_isbn, quantity)
SELECT order_id, book_isbn, quantity
FROM BookOrders;