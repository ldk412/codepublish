-- @testpoint: Regress, Function, DML_Errors
-- @owner: huangwei
-- 测试 CREATE TABLE 语法错误，预期失败：syntax error at or near "NUL"
CREATE TABLE foo (id INT4 UNIQUE NOT NULL, id2 TEXT NOT NULL PRIMARY KEY, id3 INTEGER NOT NUL);