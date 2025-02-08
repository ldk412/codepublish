-- @testpoint: Regress, Function, DQL_type_santity
-- @owner: jikang 
-- 测试用例19：检查 pg_attribute 的 attnum 是否与父表匹配
-- 预期结果：查询结果为空，表示没有问题
SELECT p1.attrelid, p1.attname, p2.oid, p2.relname
FROM pg_attribute AS p1, pg_class AS p2
WHERE p1.attrelid = p2.oid AND p1.attnum > p2.relnatts;
-- 预期结果：(0 rows)