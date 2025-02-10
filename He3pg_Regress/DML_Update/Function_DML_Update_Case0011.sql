-- @testpoint: Regress, Function, DML_Update
-- @owner: huangwei
-- 子查询更新：未返回行
UPDATE update_test SET (b,a) = (select a+1,b from update_test where a = 1000)
  WHERE a = 11;

-- 查询更新后的数据
SELECT * FROM update_test;
