-- @testpoint: Regress, Function, DML_Errors
-- @owner: huangwei
-- 测试删除不存在的函数，预期失败：function nonesuch() does not exist
DROP FUNCTION nonesuch();