-- @testpoint: Regress, Function, DML_Update
-- @owner: huangwei
-- 错误的更新操作：使用别名时引用原表名
UPDATE update_test AS t SET b = update_test.b + 10 WHERE t.a = 10;

-- 预期错误：
-- ERROR:  invalid reference to FROM-clause entry for table "update_test"
-- LINE 1: UPDATE update_test AS t SET b = update_test.b + 10 WHERE t.a...
--                                         ^
-- HINT:  Perhaps you meant to reference the table alias "t".