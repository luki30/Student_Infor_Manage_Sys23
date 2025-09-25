-- 创建数据库
CREATE DATABASE IF NOT EXISTS factory_db DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE factory_db;

-- 创建用户表
CREATE TABLE user (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL,
    created_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 创建员工表
CREATE TABLE employee (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    gender CHAR(1) NOT NULL COMMENT '性别：M-男，F-女',
    age INT NOT NULL,
    phone VARCHAR(20),
    department VARCHAR(50) NOT NULL,
    position VARCHAR(50) NOT NULL,
    salary DECIMAL(10,2) NOT NULL,
    hire_date DATE NOT NULL,
    created_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- 插入测试数据
INSERT INTO user (username, password) VALUES ('admin', '123456');

INSERT INTO employee (name, gender, age, phone, department, position, salary, hire_date)
VALUES 
('张三', 'M', 28, '13800138000', '生产部', '技术员', 5000.00, '2023-01-15'),
('李四', 'F', 32, '13900139000', '质检部', '质检员', 6000.00, '2023-02-20'); 