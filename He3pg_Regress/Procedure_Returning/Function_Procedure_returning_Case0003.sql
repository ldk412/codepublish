-- @testpoint: Regress, Procedure, returning
-- @owner: ruanxiaodong 

-- 创建临时表
CREATE TEMP TABLE foo (f1 serial, f2 text, f3 int default 42);

-- 插入数据，成功
INSERT INTO foo (f2,f3)
  VALUES ('test', DEFAULT), ('More', 11), (upper('more'), 7+9)
  RETURNING *, f1+f3 AS sum;
  
-- 删除表数据，成功
DELETE FROM foo WHERE f1 > 2 RETURNING f3, f2, f1, least(f1,f3);

-- 查询表数据，成功
SELECT * FROM foo;