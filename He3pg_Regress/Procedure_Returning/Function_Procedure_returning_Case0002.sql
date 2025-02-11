-- @testpoint: Regress, Procedure, returning
-- @owner: ruanxiaodong 

-- 创建临时表
CREATE TEMP TABLE foo (f1 serial, f2 text, f3 int default 42);

-- 插入数据，成功
INSERT INTO foo (f2,f3)
  VALUES ('test', DEFAULT), ('More', 11), (upper('more'), 7+9)
  RETURNING *, f1+f3 AS sum;

-- 更新表数据，成功
UPDATE foo SET f2 = lower(f2), f3 = DEFAULT RETURNING foo.*, f1+f3 AS sum13;

-- 查询表数据，成功
SELECT * FROM foo;