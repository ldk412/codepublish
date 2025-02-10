-- @testpoint: Regress, Function, Temp
-- @owner: zhangtao 
-- 用例描述：测试ON COMMIT DELETE ROWS
-- 创建临时表，成功
CREATE TEMP TABLE temptest(col int) ON COMMIT DELETE ROWS;

-- 创建临时表的索引，成功
CREATE INDEX ON temptest(bit_length(''));

-- 开始事务，成功
BEGIN;

-- 向临时表插入数据，成功
INSERT INTO temptest VALUES (1);
INSERT INTO temptest VALUES (2);

-- 查询临时表数据，成功
SELECT * FROM temptest;

-- 提交事务，成功
COMMIT;

-- 查询临时表数据，成功（注：数据已被删除）
SELECT * FROM temptest;

-- 删除临时表，成功
DROP TABLE temptest;