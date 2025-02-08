-- @testpoint: Regress, Function, DQL_type_santity
-- @owner: jikang 
-- 测试用例1：检查 pg_type 中非法的字段值
-- 预期结果：查询结果为空，表示没有非法值
SELECT p1.oid, p1.typname
FROM pg_type AS p1
WHERE p1.typnamespace = 0 OR
    (p1.typlen <= 0 AND p1.typlen != -1 AND p1.typlen != -2) OR
    (p1.typtype NOT IN ('b', 'c', 'd', 'e', 'p', 'r')) OR
    NOT p1.typisdefined OR
    (p1.typalign NOT IN ('c', 's', 'i', 'd')) OR
    (p1.typstorage NOT IN ('p', 'x', 'e', 'm'));
-- 预期结果：(0 rows)