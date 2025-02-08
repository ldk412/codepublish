-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例74：获取修改后的视图定义，成功

-- SQL语句
SELECT pg_get_viewdef('v_window');

-- 预期结果：执行成功