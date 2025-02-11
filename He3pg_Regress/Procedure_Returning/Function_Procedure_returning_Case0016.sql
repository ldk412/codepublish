-- @testpoint: Regress, Procedure, returning
-- @owner: ruanxiaodong 

-- 创建视图，成功
CREATE TEMP TABLE foo (f1 serial, f2 text, f3 int default 42, f4 int);
CREATE TEMP VIEW voo AS SELECT f1, f2 FROM foo;

-- 创建删除规则，成功
CREATE OR REPLACE RULE voo_d AS ON DELETE TO voo DO INSTEAD
  DELETE FROM foo WHERE f1 = old.f1
  RETURNING f1, f2;

-- 删除视图数据，成功
DELETE FROM foo WHERE f1 = 13;

-- 删除视图数据并返回结果，成功
DELETE FROM foo WHERE f2 = 'zit' RETURNING *;