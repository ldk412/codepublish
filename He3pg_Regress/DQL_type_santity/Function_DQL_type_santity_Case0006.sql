-- @testpoint: Regress, Function, DQL_type_santity
-- @owner: jikang 
-- 测试用例6：检查 typarray 是否指向正确的 varlena 数组类型
-- 预期结果：查询结果为空，表示没有问题
SELECT p1.oid, p1.typname AS basetype, p2.typname AS arraytype,
       p2.typelem, p2.typlen
FROM pg_type p1 LEFT JOIN pg_type p2 ON (p1.typarray = p2.oid)
WHERE p1.typarray <> 0 AND
      (p2.oid IS NULL OR p2.typelem <> p1.oid OR p2.typlen <> -1);
-- 预期结果：(0 rows)