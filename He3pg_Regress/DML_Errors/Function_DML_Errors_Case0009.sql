-- @testpoint: Regress, Function, DML_Errors
-- @owner: huangwei
-- 测试 DELETE 语句缺少表名，预期失败：Unsafe query: 'Delete' statement without 'where' clears all data in the table
-- ERROR: syntax error at end of input
DELETE FROM;