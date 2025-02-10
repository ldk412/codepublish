-- @testpoint: Regress, Function, DML_Update
-- @owner: huangwei
-- 更新时使用表达式
UPDATE update_test t SET b = t.b + 10 WHERE t.a = 10;

-- 查询更新后的数据
SELECT * FROM update_test;

-- 预期结果：
-- 查询更新后的数据：
--  a  | b  |  c  
-- ----+----+-----
--  10 | 20 | foo
--  10 | 20 | 
-- (2 rows)