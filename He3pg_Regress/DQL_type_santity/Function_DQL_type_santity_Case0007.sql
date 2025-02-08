-- @testpoint: Regress, Function, DQL_type_santity
-- @owner: jikang 
-- 测试用例7：检查范围类型是否有对应的 pg_range 条目
-- 预期结果：查询结果为空，表示没有问题
SELECT p1.oid, p1.typname
FROM pg_type AS p1
WHERE p1.typtype = 'r' AND
   NOT EXISTS (SELECT 1 FROM pg_range r WHERE rngtypid = p1.oid);
-- 预期结果：(0 rows)