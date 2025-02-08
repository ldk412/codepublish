-- @testpoint: Regress, Function, DQL_type_santity
-- @owner: jikang 
-- 测试用例24：检查 pg_range 的 rngsubopc 是否为有效的 btree opclass
-- 预期结果：查询结果为空，表示没有问题
SELECT p1.rngtypid, p1.rngsubtype, o.opcmethod, o.opcname
FROM pg_range p1 JOIN pg_opclass o ON o.oid = p1.rngsubopc
WHERE o.opcmethod != 403 OR
    ((o.opcintype != p1.rngsubtype) AND NOT
     (o.opcintype = 'pg_catalog.anyarray'::regtype AND
      EXISTS(select 1 from pg_catalog.pg_type where
             oid = p1.rngsubtype and typelem != 0 and typlen = -1)));
-- 预期结果：(0 rows)