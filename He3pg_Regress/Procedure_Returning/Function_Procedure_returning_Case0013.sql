-- @testpoint: Regress, Procedure, returning
-- @owner: ruanxiaodong 

-- 创建视图，成功
CREATE TEMP TABLE foo (f1 serial, f2 text, f3 int default 42, f4 int);
CREATE TEMP VIEW voo AS SELECT f1, f2 FROM foo;

-- 创建更新规则，成功
CREATE OR REPLACE RULE voo_u AS ON UPDATE TO voo DO INSTEAD
  UPDATE foo SET f1 = new.f1, f2 = new.f2 WHERE f1 = old.f1
  RETURNING f1, f2;

-- 更新视图数据并返回结果，成功
UPDATE voo SET f1 = f1 + 1 WHERE f2 = 'zoo2' RETURNING *, f1*2;