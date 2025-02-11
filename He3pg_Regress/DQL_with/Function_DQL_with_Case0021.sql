-- @testpoint: Regress, Function, DQL_with
-- @owner: jikang 
-- 测试用例 23：Another reverse-listing example（预期成功）

-- Another reverse-listing example，预期成功
SELECT pg_get_viewdef('vsubdepartment'::regclass, true);