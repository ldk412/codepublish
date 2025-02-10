-- @testpoint: Regress, Function, DML_Update
-- @owner: huangwei
-- 使用子查询进行更新
UPDATE update_test
  SET (b,a) = (select a,b from update_test where b = 41 and c = 'car')
  WHERE a = 100 AND b = 20;

-- 查询更新后的数据
SELECT * FROM update_test;

