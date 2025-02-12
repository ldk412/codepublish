-- @testpoint: Regress, Procedure, returning
-- @owner: ruanxiaodong 
-- 删除继承表数据，成功

-- 创建临时表
CREATE TEMP TABLE foo (f1 serial, f2 text, f3 int default 42, f4 int);

-- 创建继承表，成功
CREATE TEMP TABLE foochild (fc int) INHERITS (foo);

-- 插入数据到继承表，成功
INSERT INTO foochild VALUES(123,'child',999,-123);

DELETE FROM foo
  USING int8_tbl i
  WHERE foo.f1 = i.q2
  RETURNING *;

-- 查询父表和继承表数据，成功
SELECT * FROM foo;
SELECT * FROM foochild;