-- @testpoint: Regress, Function, DQL_type_santity
-- @owner: jikang 
-- 测试用例2：检查 "pass by value" 类型是否可以按值传递
-- 预期结果：查询结果为空，表示没有问题
SELECT p1.oid, p1.typname
FROM pg_type AS p1
WHERE p1.typbyval AND
    (p1.typlen != 1 OR p1.typalign != 'c') AND
    (p1.typlen != 2 OR p1.typalign != 's') AND
    (p1.typlen != 4 OR p1.typalign != 'i') AND
    (p1.typlen != 8 OR p1.typalign != 'd');
-- 预期结果：(0 rows)