-- @testpoint: Regress, Procedure, returning
-- @owner: ruanxiaodong 

-- 创建视图，成功

CREATE TEMP TABLE foo (f1 serial, f2 text, f3 int default 42, f4 int);
CREATE TEMP VIEW voo AS SELECT f1, f2 FROM foo;

-- 创建规则，成功
CREATE RULE voo_i AS ON INSERT TO voo DO INSTEAD
  INSERT INTO foo VALUES(new.*, 57);

-- 插入数据到视图，成功
INSERT INTO voo VALUES(11,'zit');

-- 插入数据到视图并返回结果，失败（预期失败）
INSERT INTO voo VALUES(12,'zoo') RETURNING *, f1*2;
-- 错误信息：cannot perform INSERT RETURNING on relation "voo"