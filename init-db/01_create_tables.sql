CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    role VARCHAR(20) NOT NULL
);

CREATE TABLE category (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL UNIQUE,
    warning_days INT NOT NULL
);

CREATE TABLE product (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category_id INT NOT NULL REFERENCES category(category_id),
    quantity INT NOT NULL,
    shelf_location VARCHAR(50) NOT NULL,
    expiration_date DATE NOT NULL,
    unit_cost DECIMAL(10,2) NOT NULL,
    added_by INT NOT NULL REFERENCES users(user_id),
    date_added TIMESTAMP NOT NULL
);

CREATE TABLE expiration_alert (
    alert_id SERIAL PRIMARY KEY,
    product_id INT NOT NULL REFERENCES product(product_id),
    alert_date DATE NOT NULL,
    is_checked BOOLEAN NOT NULL,
    checked_by INT REFERENCES users(user_id)
);

CREATE TABLE discarded_product (
    discard_id SERIAL PRIMARY KEY,
    product_id INT NOT NULL REFERENCES product(product_id),
    quantity INT NOT NULL,
    reason VARCHAR(100) NOT NULL,
    discarded_by INT NOT NULL REFERENCES users(user_id),
    discard_date DATE NOT NULL
);