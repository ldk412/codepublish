-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例36：窗口函数在未分组聚合上，成功

-- SQL语句
SELECT SUM(COUNT(f1)) OVER () FROM int4_tbl WHERE f1=42;

-- 预期结果：执行成功