-- @testpoint: Regress, Function, DQL_type_santity
-- @owner: jikang 
-- 测试用例16：检查 pg_class 中非法的字段值
-- 预期结果：查询结果为空，表示没有非法值
SELECT p1.oid, p1.relname
FROM pg_class AS p1
WHERE relkind NOT IN ('r', 'i', 'S', 't', 'v', 'm', 'c', 'f', 'p') OR
    relpersistence NOT IN ('p', 'u', 't') OR
    relreplident NOT IN ('d', 'n', 'f', 'i');
-- 预期结果：(0 rows)