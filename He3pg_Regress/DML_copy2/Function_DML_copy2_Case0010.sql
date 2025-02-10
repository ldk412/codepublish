-- @testpoint: Regress, Function, DML_copy2
-- @owner: xuhaixia 
-- 开始事务，成功
BEGIN;

-- 创建表，成功
CREATE TABLE vistest (LIKE testeoc);

-- 使用 COPY 插入数据，成功
COPY vistest FROM stdin CSV;

-- 提交事务，成功
COMMIT;

-- 查询数据，成功
SELECT * FROM vistest;