-- @testpoint: Regress, Function, Aggregates
-- @owner: zhangwenlin 
-- 测试 STRICT 检查，成功
SELECT min(x ORDER BY y) FROM (VALUES(1, NULL)) AS d(x,y);

-- 测试 STRICT 检查，成功
SELECT min(x ORDER BY y) FROM (VALUES(1, 2)) AS d(x,y);