-- @testpoint: Regress, Function, DQL_type_santity
-- @owner: jikang 
-- 测试用例25：检查 pg_range 的 rngcanonical 函数是否正确
-- 预期结果：查询结果为空，表示没有问题
SELECT p1.rngtypid, p1.rngsubtype, p.proname
FROM pg_range p1 JOIN pg_proc p ON p.oid = p1.rngcanonical
WHERE pronargs != 1 OR proargtypes[0] != rngtypid OR prorettype != rngtypid;
-- 预期结果：(0 rows)