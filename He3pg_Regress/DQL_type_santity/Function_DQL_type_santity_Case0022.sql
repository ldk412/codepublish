-- @testpoint: Regress, Function, DQL_type_santity
-- @owner: jikang 
-- 测试用例22：检查 pg_range 中非法的字段值
-- 预期结果：查询结果为空，表示没有非法值
SELECT p1.rngtypid, p1.rngsubtype
FROM pg_range AS p1
WHERE p1.rngtypid = 0 OR p1.rngsubtype = 0 OR p1.rngsubopc = 0;
-- 预期结果：(0 rows)