-- @testpoint: Regress, Function, DQL_type_santity
-- @owner: jikang 
-- 测试用例21：检查 pg_attribute 的类型是否与 pg_type 匹配
-- 预期结果：查询结果为空，表示没有问题
SELECT p1.attrelid, p1.attname, p2.oid, p2.typname
FROM pg_attribute AS p1, pg_type AS p2
WHERE p1.atttypid = p2.oid AND
    (p1.attlen != p2.typlen OR
     p1.attalign != p2.typalign OR
     p1.attbyval != p2.typbyval OR
     (p1.attstorage != p2.typstorage AND p1.attstorage != 'p'));
-- 预期结果：(0 rows)