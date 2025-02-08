-- @testpoint: Regress, Function, DQL_type_santity
-- @owner: jikang 
-- 测试用例5：检查类型是否应该有对应的数组类型
-- 预期结果：查询结果为空，表示没有问题
SELECT p1.oid, p1.typname
FROM pg_type AS p1
WHERE p1.typtype NOT IN ('c', 'd', 'p') AND p1.typname NOT LIKE E'\\_%'
    AND NOT EXISTS
    (SELECT 1 FROM pg_type AS p2
     WHERE p2.typname = ('_' || p1.typname)::name AND
           p2.typelem = p1.oid AND p1.typarray = p2.oid);
-- 预期结果：(0 rows)