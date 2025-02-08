-- @testpoint: Regress, Function, DQL_type_santity
-- @owner: jikang 
-- 测试用例18：检查 pg_attribute 中非法的字段值
-- 预期结果：查询结果为空，表示没有非法值
SELECT p1.attrelid, p1.attname
FROM pg_attribute AS p1
WHERE p1.attrelid = 0 OR p1.atttypid = 0 OR p1.attnum = 0 OR
    p1.attcacheoff != -1 OR p1.attinhcount < 0 OR
    (p1.attinhcount = 0 AND NOT p1.attislocal);
-- 预期结果：(0 rows)