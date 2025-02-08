-- @testpoint: Regress, Function, DQL_type_santity
-- @owner: jikang 
-- 测试用例9：检查类型是否提供了文本转换例程
-- 预期结果：查询结果为空，表示没有问题
SELECT p1.oid, p1.typname
FROM pg_type AS p1
WHERE (p1.typinput = 0 OR p1.typoutput = 0);
-- 预期结果：(0 rows)