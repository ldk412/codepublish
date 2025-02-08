-- @testpoint: Regress, Function, DQL_type_santity
-- @owner: jikang 
-- 测试用例4：检查复合类型是否有对应的 pg_class 条目
-- 预期结果：查询结果为空，表示没有问题
SELECT p1.oid, p1.typname
FROM pg_type AS p1
WHERE (p1.typtype = 'c' AND p1.typrelid = 0) OR
    (p1.typtype != 'c' AND p1.typrelid != 0);
-- 预期结果：(0 rows)