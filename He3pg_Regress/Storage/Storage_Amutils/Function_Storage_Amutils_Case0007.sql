-- @testpoint: Regress, Function, Storage_Amutils
-- @owner: huangwei
-- 测试包含列的索引属性，成功
DROP INDEX IF EXISTS foocover;
DROP TABLE IF EXISTS foo;
CREATE TEMP TABLE foo (f1 int, f2 int, f3 int, f4 int);
CREATE INDEX foocover ON foo (f1) INCLUDE (f2, f3);
SELECT col, prop, pg_index_column_has_property(o, col, prop)
FROM (VALUES ('foocover'::regclass)) v1(o),
     (VALUES (1,'orderable'),(2,'asc'),(3,'desc'),
             (4,'nulls_first'),(5,'nulls_last'),
             (6,'distance_orderable'),(7,'returnable'),
             (8, 'bogus')) v2(idx,prop),
     generate_series(1,3) col
ORDER BY col, idx;

DROP INDEX IF EXISTS foocover;
DROP TABLE IF EXISTS foo;
-- 预期结果：
--  col |        prop        | pg_index_column_has_property 
-- -----+--------------------+------------------------------
--    1 | orderable          | t
--    1 | asc                | t
--    1 | desc               | f
--    1 | nulls_first        | f
--    1 | nulls_last         | t
--    1 | distance_orderable | f
--    1 | returnable         | t
--    1 | bogus              | 
--    2 | orderable          | f
--    2 | asc                | 
--    2 | desc               | 
--    2 | nulls_first        | 
--    2 | nulls_last         | 
--    2 | distance_orderable | f
--    2 | returnable         | t
--    2 | bogus              | 
--    3 | orderable          | f
--    3 | asc                | 
--    3 | desc               | 
--    3 | nulls_first        | 
--    3 | nulls_last         | 
--    3 | distance_orderable | f
--    3 | returnable         | t
--    3 | bogus              | 
-- (24 rows)