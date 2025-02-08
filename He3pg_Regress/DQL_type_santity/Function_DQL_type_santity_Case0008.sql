-- @testpoint: Regress, Function, DQL_type_santity
-- @owner: jikang 
-- 测试用例8：检查范围类型的对齐方式是否正确
-- 预期结果：查询结果为空，表示没有问题
SELECT p1.oid, p1.typname, p1.typalign, p2.typname, p2.typalign
FROM pg_type AS p1
     LEFT JOIN pg_range AS r ON rngtypid = p1.oid
     LEFT JOIN pg_type AS p2 ON rngsubtype = p2.oid
WHERE p1.typtype = 'r' AND
    (p1.typalign != (CASE WHEN p2.typalign = 'd' THEN 'd'::"char"
                          ELSE 'i'::"char" END)
     OR p2.oid IS NULL);
-- 预期结果：(0 rows)