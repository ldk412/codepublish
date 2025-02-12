-- @testpoint: Regress, Function, alter_table
-- @owner: ruanxiaodong
-- 重命名约束与继承
DROP TABLE IF EXISTS constraint_rename_test,constraint_rename_test2;
CREATE TABLE constraint_rename_test (a int CONSTRAINT con1 CHECK (a > 0), b int, c int);
CREATE TABLE constraint_rename_test2 (a int CONSTRAINT con1 CHECK (a > 0), d int) INHERITS (constraint_rename_test);
-- 重命名继承的约束，预期失败
ALTER TABLE ONLY constraint_rename_test RENAME CONSTRAINT con1 TO con1foo; -- 预期失败，需要在子表中也重命名
ALTER TABLE constraint_rename_test RENAME CONSTRAINT con1 TO con1foo;