CREATE DATABASE IF NOT EXISTS coal_tracker CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE coal_tracker;

CREATE TABLE IF NOT EXISTS users (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  user_id VARCHAR(40) NOT NULL UNIQUE,
  company_name VARCHAR(140) NOT NULL,
  full_name VARCHAR(120) NOT NULL,
  role ENUM('SUPPLIER','DEMANDER') NOT NULL,
  password_hash VARCHAR(256) NOT NULL,
  google_sub VARCHAR(255) NULL UNIQUE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE IF NOT EXISTS inventory (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  supplier_id BIGINT NOT NULL,
  coal_grade VARCHAR(100) NOT NULL,
  location VARCHAR(140) NOT NULL,
  quantity DECIMAL(12,2) NOT NULL DEFAULT 0,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_inventory_supplier FOREIGN KEY (supplier_id) REFERENCES users(id),
  CONSTRAINT chk_inventory_quantity CHECK (quantity >= 0)
);
CREATE TABLE IF NOT EXISTS shipments (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  shipment_code VARCHAR(24) NOT NULL UNIQUE,
  supplier_id BIGINT NOT NULL,
  demander_id BIGINT NOT NULL,
  inventory_id BIGINT NOT NULL,
  source VARCHAR(140) NOT NULL,
  destination VARCHAR(140) NOT NULL,
  coal_grade VARCHAR(100) NOT NULL,
  quantity DECIMAL(12,2) NOT NULL,
  quality_notes VARCHAR(500) NOT NULL DEFAULT '',
  shipment_details VARCHAR(500) NOT NULL DEFAULT '',
  dispatch_date DATE NULL,
  delivery_date DATE NULL,
  status ENUM('Pending','In Transit','Delivered','Delayed','Rejected') NOT NULL DEFAULT 'Pending',
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_ship_supplier FOREIGN KEY (supplier_id) REFERENCES users(id),
  CONSTRAINT fk_ship_demander FOREIGN KEY (demander_id) REFERENCES users(id),
  CONSTRAINT fk_ship_inventory FOREIGN KEY (inventory_id) REFERENCES inventory(id),
  CONSTRAINT chk_shipment_quantity CHECK (quantity > 0)
);
