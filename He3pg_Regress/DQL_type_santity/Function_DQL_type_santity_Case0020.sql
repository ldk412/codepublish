-- @testpoint: Regress, Function, DQL_type_santity
-- @owner: jikang 
-- 测试用例20：检查 pg_attribute 的数量是否与 pg_class 中的 relnatts 匹配
-- 预期结果：查询结果为空，表示没有问题
SELECT p1.oid, p1.relname
FROM pg_class AS p1
WHERE p1.relnatts != (SELECT count(*) FROM pg_attribute AS p2
                      WHERE p2.attrelid = p1.oid AND p2.attnum > 0);
-- 预期结果：(0 rows)