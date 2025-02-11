-- @testpoint: Regress, Procedure, returning
-- @owner: ruanxiaodong 

-- 创建视图，成功
CREATE TEMP TABLE foo (f1 serial, f2 text, f3 int default 42, f4 int);
CREATE TEMP VIEW voo AS SELECT f1, f2 FROM foo;

-- 插入数据到表并使用别名，成功
INSERT INTO foo AS bar DEFAULT VALUES RETURNING *;

-- 插入数据到表并使用别名，失败（预期失败）
-- INSERT INTO foo AS bar DEFAULT VALUES RETURNING foo.*;
-- 错误信息：invalid reference to FROM-clause entry for table "foo"

-- 插入数据到表并使用别名，成功
INSERT INTO foo AS bar DEFAULT VALUES RETURNING bar.*;

-- 插入数据到表并使用别名，成功
INSERT INTO foo AS bar DEFAULT VALUES RETURNING bar.f3;