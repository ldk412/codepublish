-- @testpoint: Regress, Function, DML_Update
-- @owner: huangwei
-- 使用相关子查询进行更新
UPDATE update_test o
  SET (b,a) = (select a+1,b from update_test i
               where i.a=o.a and i.b=o.b and i.c is not distinct from o.c);

-- 查询更新后的数据
SELECT * FROM update_test;
