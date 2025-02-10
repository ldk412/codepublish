-- @testpoint: Regress, Function, DML_Random
-- @owner: huangwei
-- 创建测试表 onek
CREATE TABLE onek (
    unique1 INT PRIMARY KEY,
    unique2 INT,
    stringu1 TEXT
);

-- 插入测试数据
INSERT INTO onek (unique1, unique2, stringu1)
SELECT i, i * 2, 'test' FROM generate_series(1, 1000) AS i;

-- 查询表中的初始行数，应为 1000
SELECT count(*) FROM onek;

-- 预期结果：
--  count 
-- -------
--   1000
-- (1 row)