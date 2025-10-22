-- DDL para PostgreSQL (ejemplo)
CREATE TABLE customers (
  customer_id SERIAL PRIMARY KEY,
  name VARCHAR(200) NOT NULL,
  email VARCHAR(200) UNIQUE,
  created_at TIMESTAMP DEFAULT now()
);

CREATE TABLE products (
  product_id SERIAL PRIMARY KEY,
  sku VARCHAR(100) UNIQUE,
  name VARCHAR(255),
  category VARCHAR(100),
  price NUMERIC(12,2)
);

CREATE TABLE orders (
  order_id BIGSERIAL PRIMARY KEY,
  customer_id INT REFERENCES customers(customer_id),
  order_date TIMESTAMP,
  total_amount NUMERIC(12,2),
  status VARCHAR(50)
);

CREATE TABLE order_items (
  order_item_id BIGSERIAL PRIMARY KEY,
  order_id BIGINT REFERENCES orders(order_id),
  product_id INT REFERENCES products(product_id),
  qty INT,
  unit_price NUMERIC(12,2)
);
