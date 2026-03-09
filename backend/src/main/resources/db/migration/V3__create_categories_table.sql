CREATE TABLE categories (
                            id BIGINT AUTO_INCREMENT PRIMARY KEY,
                            name VARCHAR(100) NOT NULL,
                            parent_id BIGINT DEFAULT NULL,
                            slug VARCHAR(150) UNIQUE NOT NULL,
                            description TEXT,
                            size_type ENUM('LETTER', 'WAIST_INCH', 'SHOE_EU', 'FREE', 'OTHER') DEFAULT 'LETTER',
                            size_options JSON,
                            is_visible BOOLEAN DEFAULT TRUE,
                            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                            updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
                            deleted_at TIMESTAMP NULL DEFAULT NULL,
                            FOREIGN KEY (parent_id) REFERENCES categories(id) ON DELETE SET NULL,
                            INDEX idx_slug (slug),
                            INDEX idx_parent_id (parent_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;