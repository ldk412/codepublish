-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例18：分位数参数无效，失败

-- SQL语句
-- 预期结果：执行失败，参数必须大于零
SELECT ntile(NULL) OVER (ORDER BY ten, four), ten, four FROM tenk1 LIMIT 2;