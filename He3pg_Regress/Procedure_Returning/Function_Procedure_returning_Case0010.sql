-- @testpoint: Regress, Procedure, returning
-- @owner: ruanxiaodong 

-- 创建临时表
CREATE TEMP TABLE foo (f1 serial, f2 text, f3 int default 42, f4 int);

-- 创建继承表，成功
CREATE TEMP TABLE foochild (fc int) INHERITS (foo);

-- 插入数据到继承表，成功
INSERT INTO foochild VALUES(123,'child',999,-123);

-- 更新继承表数据，成功
UPDATE foo SET f4 = f4 + f3 WHERE f4 = 99 RETURNING *;

-- 查询父表和继承表数据，成功
SELECT * FROM foo;
SELECT * FROM foochild;