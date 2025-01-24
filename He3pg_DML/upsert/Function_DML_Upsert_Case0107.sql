--@owner:huangwei
-- @testpoint: 创建列存表指定主键约束

DROP TABLE IF EXISTS mykey_0a;

-- 创建表，指定 id 字段为主键
CREATE TABLE mykey_0a
(
    name CHAR(20),
    id INT PRIMARY KEY,
    address CHAR(50)
);

-- 清理环境
DROP TABLE mykey_0a CASCADE;