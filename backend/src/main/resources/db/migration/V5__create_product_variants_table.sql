CREATE TABLE product_variants (
                                  id BIGINT AUTO_INCREMENT PRIMARY KEY,
                                  product_id BIGINT NOT NULL,
                                  sku VARCHAR(50) UNIQUE NOT NULL,
                                  color VARCHAR(50) NOT NULL,
                                  size VARCHAR(20) NOT NULL,
                                  price DECIMAL(12,2),
                                  stock_quantity INT NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
                                  weight DECIMAL(10,2) DEFAULT 0.00,
                                  is_available BOOLEAN GENERATED ALWAYS AS (stock_quantity > 0) STORED,
                                  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                                  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
                                  deleted_at TIMESTAMP NULL DEFAULT NULL,
                                  FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE,
                                  INDEX idx_sku (sku),
                                  INDEX idx_product_stock (product_id, stock_quantity),
                                  INDEX idx_color_size (product_id, color, size)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;