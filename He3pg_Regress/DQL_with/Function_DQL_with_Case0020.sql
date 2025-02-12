-- @testpoint: Regress, Function, DQL_with
-- @owner: jikang 
-- 测试用例 22：Check reverse listing（预期成功）

-- Check reverse listing，预期成功
SELECT pg_get_viewdef('vsubdepartment'::regclass);