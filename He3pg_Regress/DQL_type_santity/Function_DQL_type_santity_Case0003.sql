-- @testpoint: Regress, Function, DQL_type_santity
-- @owner: jikang 
-- 测试用例3：检查 "toastable" 类型是否为 varlena 类型
-- 预期结果：查询结果为空，表示没有问题
SELECT p1.oid, p1.typname
FROM pg_type AS p1
WHERE p1.typstorage != 'p' AND
    (p1.typbyval OR p1.typlen != -1);
-- 预期结果：(0 rows)