-- @testpoint: Regress, Function, Storage_Amutils
-- @owner: huangwei
-- 测试 gist 索引的属性，成功
DROP INDEX IF EXISTS gcircleind;
DROP TABLE IF EXISTS test_table;
CREATE TABLE test_table (
                            id INT PRIMARY KEY,
                            data TEXT
);

-- 创建一个 B树索引
CREATE INDEX gcircleind ON test_table (id);
SELECT prop,
       pg_indexam_has_property(a.oid, prop) AS "AM",
       pg_index_has_property('gcircleind'::regclass, prop) AS "Index",
       pg_index_column_has_property('gcircleind'::regclass, 1, prop) AS "Column"
FROM pg_am a,
     unnest(array['asc', 'desc', 'nulls_first', 'nulls_last',
                  'orderable', 'distance_orderable', 'returnable',
                  'search_array', 'search_nulls',
                  'clusterable', 'index_scan', 'bitmap_scan',
                  'backward_scan',
                  'can_order', 'can_unique', 'can_multi_col',
                  'can_exclude', 'can_include',
                  'bogus']::text[])
     WITH ORDINALITY AS u(prop, ord)
WHERE a.amname = 'gist'
ORDER BY ord;

DROP INDEX gcircleind;
DROP TABLE test_table;
-- 预期结果：
--        prop        | AM | Index | Column 
----------------------+----+-------+--------
-- asc                |    |       | f
-- desc               |    |       | f
-- nulls_first        |    |       | f
-- nulls_last         |    |       | f
-- orderable          |    |       | f
-- distance_orderable |    |       | t
-- returnable         |    |       | f
-- search_array       |    |       | f
-- search_nulls       |    |       | t
-- clusterable        |    | t     | 
-- index_scan         |    | t     | 
-- bitmap_scan        |    | t     | 
-- backward_scan      |    | f     | 
-- can_order          | f  |       | 
-- can_unique         | f  |       | 
-- can_multi_col      | t  |       | 
-- can_exclude        | t  |       | 
-- can_include        | f  |       | 
-- bogus              |    |       | 
-- (19 rows)