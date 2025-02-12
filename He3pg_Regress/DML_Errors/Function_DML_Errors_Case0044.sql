-- @testpoint: Regress, Function, DML_Errors
-- @owner: huangwei
-- 测试语法错误位置，预期失败：syntax error at or near "123"
INSERT INTO 123 VALUES(123);