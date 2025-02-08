-- @testpoint: Regress, Function, Storage_Amutils
-- @owner: huangwei
-- 测试 pg_index_column_has_property 的额外检查，成功
DROP INDEX IF EXISTS fooindex;
DROP TABLE IF EXISTS foo;
CREATE TEMP TABLE foo (f1 int, f2 int, f3 int, f4 int);
CREATE INDEX fooindex ON foo (f1 DESC, f2 ASC, f3 NULLS FIRST, f4 NULLS LAST);
SELECT col, prop, pg_index_column_has_property(o, col, prop)
FROM (VALUES ('fooindex'::regclass)) v1(o),
     (VALUES (1,'orderable'),(2,'asc'),(3,'desc'),
             (4,'nulls_first'),(5,'nulls_last'),
             (6, 'bogus')) v2(idx,prop),
     generate_series(1,4) col
ORDER BY col, idx;
DROP INDEX IF EXISTS fooindex;
DROP TABLE IF EXISTS foo;
-- 预期结果：
--  col |    prop     | pg_index_column_has_property 
-- -----+-------------+------------------------------
--    1 | orderable   | t
--    1 | asc         | f
--    1 | desc        | t
--    1 | nulls_first | t
--    1 | nulls_last  | f
--    1 | bogus       | 
--    2 | orderable   | t
--    2 | asc         | t
--    2 | desc        | f
--    2 | nulls_first | f
--    2 | nulls_last  | t
--    2 | bogus       | 
--    3 | orderable   | t
--    3 | asc         | t
--    3 | desc        | f
--    3 | nulls_first | t
--    3 | nulls_last  | f
--    3 | bogus       | 
--    4 | orderable   | t
--    4 | asc         | t
--    4 | desc        | f
--    4 | nulls_first | f
--    4 | nulls_last  | t
--    4 | bogus       | 
-- (24 rows)