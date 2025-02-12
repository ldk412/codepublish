-- @testpoint: Regress, Procedure, returning
-- @owner: ruanxiaodong 

-- 创建视图，成功
CREATE TEMP TABLE foo (f1 serial, f2 text, f3 int default 42, f4 int);
CREATE TEMP VIEW voo AS SELECT f1, f2 FROM foo;

-- 创建连接表，成功
CREATE TEMP TABLE joinme (f2j text, other int);

-- 插入数据到连接表，成功
INSERT INTO joinme VALUES('more', 12345);
INSERT INTO joinme VALUES('zoo2', 54321);
INSERT INTO joinme VALUES('other', 0);

-- 创建连接视图，成功
CREATE TEMP VIEW joinview AS
  SELECT foo.*, other FROM foo JOIN joinme ON (f2 = f2j);

-- 创建连接视图更新规则，成功
CREATE RULE joinview_u AS ON UPDATE TO joinview DO INSTEAD
  UPDATE foo SET f1 = new.f1, f3 = new.f3
    FROM joinme WHERE f2 = f2j AND f2 = old.f2
    RETURNING foo.*, other;

-- 更新连接视图数据并返回结果，成功
UPDATE joinview SET f1 = f1 + 1 WHERE f3 = 57 RETURNING *, other + 1;