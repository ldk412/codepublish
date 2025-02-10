-- @testpoint: Regress, Function, DML_Update
-- @owner: huangwei
-- 使用 VALUES 和 FROM 子句进行更新
UPDATE update_test SET a=v.i FROM (VALUES(100, 20)) AS v(i, j)
  WHERE update_test.b = v.j;

-- 查询更新后的数据
SELECT * FROM update_test;

-- 预期结果：
-- 查询更新后的数据：
--   a  | b  |  c  
-- -----+----+-----
--  100 | 20 | foo
--  100 | 20 | 
-- (2 rows)