-- @testpoint: Regress, Function, DQL_type_santity
-- @owner: jikang 
-- 测试用例17：检查索引是否具有访问方法，其他对象则不应有
-- 预期结果：查询结果为空，表示没有问题
SELECT p1.oid, p1.relname
FROM pg_class AS p1
WHERE (p1.relkind = 'i' AND p1.relam = 0) OR
    (p1.relkind != 'i' AND p1.relam != 0);
-- 预期结果：(0 rows)