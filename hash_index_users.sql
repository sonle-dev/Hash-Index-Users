
-- TẠO BẢNG USERS

CREATE TABLE users
(
    user_id SERIAL PRIMARY KEY,
    email VARCHAR(100) NOT NULL,
    username VARCHAR(50) NOT NULL
);

-- THÊM DỮ LIỆU MẪU LỚN

INSERT INTO users(email, username)
SELECT
    'user' || generate_series || '@example.com',
    'user_' || generate_series
FROM generate_series(1, 500000);

-- Thêm đúng email cần test
INSERT INTO users(email, username)
VALUES
    ('example@example.com', 'example_user');


-- TRUY VẤN TRƯỚC KHI TẠO HASH INDEX

EXPLAIN ANALYZE
SELECT *
FROM users
WHERE email = 'example@example.com';

-- TẠO HASH INDEX TRÊN CỘT EMAIL

CREATE INDEX idx_users_email_hash
    ON users USING HASH(email);

-- TRUY VẤN SAU KHI TẠO HASH INDEX

EXPLAIN ANALYZE
SELECT *
FROM users
WHERE email = 'example@example.com';


-- KIỂM TRA INDEX ĐÃ TẠO

SELECT
    indexname,
    indexdef
FROM pg_indexes
WHERE tablename = 'users';