-- @testpoint: Regress, Function, DML_Update
-- @owner: huangwei
-- 使用别名进行更新操作
UPDATE update_test AS t SET b = 10 WHERE t.a = 10;

-- 查询更新后的数据
SELECT * FROM update_test;

-- 预期结果：
-- 查询更新后的数据：
--  a  | b  |  c  
-- ----+----+-----
--  10 | 10 | foo
--  10 | 10 | 
-- (2 rows)