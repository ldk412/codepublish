-- @testpoint: Regress, Function, DQL_type_santity
-- @owner: jikang 
-- 测试用例26：检查 pg_range 的 rngsubdiff 函数是否正确
-- 预期结果：查询结果为空，表示没有问题
SELECT p1.rngtypid, p1.rngsubtype, p.proname
FROM pg_range p1 JOIN pg_proc p ON p.oid = p1.rngsubdiff
WHERE pronargs != 2
    OR proargtypes[0] != rngsubtype OR proargtypes[1] != rngsubtype
    OR prorettype != 'pg_catalog.float8'::regtype;
-- 预期结果：(0 rows)