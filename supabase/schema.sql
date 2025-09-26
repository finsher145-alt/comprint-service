-- ===========================================
-- Supabase Schema for IMS Database
-- ===========================================

-- 1. auth_users
CREATE TABLE auth_users (
    id INT PRIMARY KEY
);

-- 2. users
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR,
    email VARCHAR UNIQUE,
    role VARCHAR,
    staff_id VARCHAR,
    address VARCHAR,
    contact_number VARCHAR,
    profile_image_url VARCHAR,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);

-- 3. customers
CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    name VARCHAR,
    email VARCHAR UNIQUE,
    phone VARCHAR,
    address VARCHAR,
    company VARCHAR,
    created_by INT REFERENCES users(id),
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);

-- 4. product_categories
CREATE TABLE product_categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR,
    description TEXT,
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);

-- 5. products
CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name VARCHAR,
    description TEXT,
    sku VARCHAR UNIQUE,
    category_id INT REFERENCES product_categories(id),
    cost_price DECIMAL,
    selling_price DECIMAL,
    comission_rate DECIMAL,
    image_url VARCHAR,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);

-- 6. inventory
CREATE TABLE inventory (
    id SERIAL PRIMARY KEY,
    product_id INT REFERENCES products(id),
    quantity INT,
    reorder_level INT,
    last_restock_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);

-- 7. service_categories
CREATE TABLE service_categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR,
    description TEXT,
    estimated_duration VARCHAR,
    base_price DECIMAL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);

-- 8. service_requests
CREATE TABLE service_requests (
    id SERIAL PRIMARY KEY,
    request_number VARCHAR,
    customer_id INT REFERENCES customers(id),
    service_category_id INT REFERENCES service_categories(id),
    assigned_technician_id INT REFERENCES users(id),
    created_by INT REFERENCES users(id),
    title VARCHAR,
    description TEXT,
    device_type VARCHAR,
    device_name VARCHAR,
    device_model VARCHAR,
    device_serial_number VARCHAR,
    priority VARCHAR,
    requested_date TIMESTAMP,
    assigned_date TIMESTAMP,
    started_date TIMESTAMP,
    completed_date TIMESTAMP,
    estimated_completion TIMESTAMP,
    estimated_cost DECIMAL,
    final_cost DECIMAL,
    payment_status VARCHAR,
    payment_method VARCHAR,
    customer_notes TEXT,
    technician_notes TEXT,
    internal_notes TEXT,
    payment_notes TEXT,
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);

-- 9. service_request_updates
CREATE TABLE service_request_updates (
    id SERIAL PRIMARY KEY,
    service_request_id INT REFERENCES service_requests(id),
    updated_by INT REFERENCES users(id),
    status_from VARCHAR,
    status_to VARCHAR,
    update_type VARCHAR,
    description TEXT,
    is_customer_visible BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT NOW(),
    created_by INT REFERENCES users(id)
);

-- 10. service_request_attachments
CREATE TABLE service_request_attachments (
    id SERIAL PRIMARY KEY,
    service_request_id INT REFERENCES service_requests(id),
    uploaded_by INT REFERENCES users(id),
    file_name VARCHAR,
    file_url VARCHAR,
    file_type VARCHAR,
    file_size INT,
    description TEXT,
    is_customer_visible BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT NOW()
);

-- 11. service_parts_used
CREATE TABLE service_parts_used (
    id SERIAL PRIMARY KEY,
    service_request_id INT REFERENCES service_requests(id),
    product_id INT REFERENCES products(id),
    quantity INT,
    unit_cost DECIMAL,
    total_cost DECIMAL,
    added_by INT REFERENCES users(id),
    created_at TIMESTAMP DEFAULT NOW()
);

-- 12. sales
CREATE TABLE sales (
    id SERIAL PRIMARY KEY,
    invoice_number VARCHAR,
    customer_id INT REFERENCES customers(id),
    sales_person_id INT REFERENCES users(id),
    sale_date TIMESTAMP,
    sale_total DECIMAL,
    tax_amount DECIMAL,
    discount_amount DECIMAL,
    total_amount DECIMAL,
    payment_status VARCHAR,
    payment_method VARCHAR,
    notes TEXT,
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);

-- 13. sale_items
CREATE TABLE sale_items (
    id SERIAL PRIMARY KEY,
    sale_id INT REFERENCES sales(id),
    product_id INT REFERENCES products(id),
    quantity INT,
    unit_price DECIMAL,
    comission_rate DECIMAL,
    discount_percent DECIMAL,
    total_price DECIMAL,
    created_at TIMESTAMP DEFAULT NOW()
);

-- 14. sale_commissions
CREATE TABLE sale_commissions (
    id SERIAL PRIMARY KEY,
    sale_id INT REFERENCES sales(id),
    sales_person_id INT REFERENCES users(id),
    comission_amount DECIMAL,
    is_paid BOOLEAN DEFAULT FALSE,
    payment_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);

-- 15. transactions
CREATE TABLE transactions (
    id SERIAL PRIMARY KEY,
    amount DECIMAL,
    type VARCHAR,
    user_id INT REFERENCES users(id),
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);

-- 16. job_permissions
CREATE TABLE job_permissions (
    id SERIAL PRIMARY KEY
);
