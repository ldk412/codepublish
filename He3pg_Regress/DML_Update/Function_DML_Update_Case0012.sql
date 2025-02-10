-- @testpoint: Regress, Function, DML_Update
-- @owner: huangwei
-- 使用 ROW 表达式进行更新
UPDATE update_test SET (a,b) = ROW(v.*) FROM (VALUES(21, 100)) AS v(i, j)
  WHERE update_test.a = v.i;

-- 查询更新后的数据
SELECT * FROM update_test;

