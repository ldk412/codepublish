-- @testpoint: Regress, Function, Temp
-- @owner: zhangtao 
-- 用例描述：测试ON COMMIT DROP
-- 开始事务，成功
BEGIN;

-- 创建临时表，成功
CREATE TEMP TABLE temptest(col int) ON COMMIT DROP;

-- 向临时表插入数据，成功
INSERT INTO temptest VALUES (1);
INSERT INTO temptest VALUES (2);

-- 查询临时表数据，成功
SELECT * FROM temptest;

-- 提交事务，成功
COMMIT;

-- 查询临时表数据，失败（注：表已被删除）
-- SELECT * FROM temptest;