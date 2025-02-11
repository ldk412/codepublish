-- @testpoint: Regress, Function, DML_Errors
-- @owner: huangwei
-- 测试 ALTER TABLE 语句缺少表名，预期失败：syntax error at end of input
ALTER TABLE RENAME;