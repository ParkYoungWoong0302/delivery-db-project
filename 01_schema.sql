-- =========================
-- Database Schema
-- Delivery Service Project
-- =========================

-- USER
CREATE TABLE `USER` (
    user_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    phone VARCHAR(20) UNIQUE,
    address VARCHAR(100)
);

-- STORE
CREATE TABLE STORE (
    store_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    address VARCHAR(100),
    phone VARCHAR(20)
);

-- MENU
CREATE TABLE MENU (
    menu_id INT PRIMARY KEY,
    store_id INT NOT NULL,
    name VARCHAR(50) NOT NULL,
    price INT NOT NULL CHECK (price > 0),
    FOREIGN KEY (store_id) REFERENCES STORE(store_id)
);

-- ORDER
CREATE TABLE `ORDER` (
    order_id INT PRIMARY KEY,
    user_id INT NOT NULL,
    store_id INT NOT NULL,
    order_time DATETIME NOT NULL,
    total_amount INT NOT NULL CHECK (total_amount >= 0),
    status VARCHAR(20),
    FOREIGN KEY (user_id) REFERENCES `USER`(user_id),
    FOREIGN KEY (store_id) REFERENCES STORE(store_id)
);

-- ORDERITEM
CREATE TABLE ORDERITEM (
    order_id INT,
    menu_id INT,
    quantity INT NOT NULL CHECK (quantity > 0),
    price INT NOT NULL,
    PRIMARY KEY (order_id, menu_id),
    FOREIGN KEY (order_id) REFERENCES `ORDER`(order_id),
    FOREIGN KEY (menu_id) REFERENCES MENU(menu_id)
);

-- PAYMENT
CREATE TABLE PAYMENT (
    payment_id INT PRIMARY KEY,
    order_id INT UNIQUE,
    amount INT NOT NULL CHECK (amount >= 0),
    method VARCHAR(20),
    payment_time DATETIME,
    FOREIGN KEY (order_id) REFERENCES `ORDER`(order_id)
);

-- RIDER
CREATE TABLE RIDER (
    rider_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    phone VARCHAR(20)
);

-- DELIVERY
CREATE TABLE DELIVERY (
    delivery_id INT PRIMARY KEY,
    order_id INT UNIQUE,
    rider_id INT NOT NULL,
    delivery_time DATETIME,
    address VARCHAR(100),
    status VARCHAR(20),
    FOREIGN KEY (order_id) REFERENCES `ORDER`(order_id),
    FOREIGN KEY (rider_id) REFERENCES RIDER(rider_id)
);

-- REVIEW
CREATE TABLE REVIEW (
    review_id INT PRIMARY KEY,
    order_id INT UNIQUE,
    rating INT CHECK (rating BETWEEN 1 AND 5),
    comment VARCHAR(255),
    review_date DATETIME,
    FOREIGN KEY (order_id) REFERENCES `ORDER`(order_id)
);

-- =========================
-- Indexes
-- =========================

CREATE INDEX idx_order_user ON `ORDER` (user_id);
CREATE INDEX idx_order_store ON `ORDER` (store_id);
