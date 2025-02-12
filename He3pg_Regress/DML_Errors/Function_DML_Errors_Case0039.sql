-- @testpoint: Regress, Function, DML_Errors
-- @owner: huangwei
-- 测试删除不存在的规则，预期失败：relation "noplace" does not exist
DROP RULE nonesuch ON noplace;