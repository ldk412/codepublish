-- @testpoint: Regress, Procedure, returning
-- @owner: ruanxiaodong 

-- 创建临时表
CREATE TEMP TABLE foo (f1 serial, f2 text, f3 int default 42);

-- 插入数据，成功
INSERT INTO foo (f2,f3)
  VALUES ('test', DEFAULT), ('More', 11), (upper('more'), 7+9)
  RETURNING *, f1+f3 AS sum;

-- 更新数据时使用连接，成功
UPDATE foo SET f3 = f3*2
  FROM int4_tbl i
  WHERE foo.f1 + 123455 = i.f1
  RETURNING foo.*, i.f1 as "i.f1";