-- @testpoint: Regress, Function, DQL_type_santity
-- @owner: jikang 
-- 测试用例23：检查 pg_range 的 rngcollation 是否正确
-- 预期结果：查询结果为空，表示没有问题
SELECT p1.rngtypid, p1.rngsubtype, p1.rngcollation, t.typcollation
FROM pg_range p1 JOIN pg_type t ON t.oid = p1.rngsubtype
WHERE (rngcollation = 0) != (typcollation = 0);
-- 预期结果：(0 rows)