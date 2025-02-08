-- @testpoint: Regress, Function, Storage_Amutils
-- @owner: huangwei
-- 测试 btree 索引访问方法的属性，成功
DROP INDEX IF EXISTS onek_hundred;
DROP TABLE IF EXISTS test_table;
CREATE TABLE test_table (
                            id INT PRIMARY KEY,
                            data TEXT
);

-- 创建一个 B树索引
CREATE INDEX onek_hundred ON test_table (id);

SELECT prop,
       pg_indexam_has_property(a.oid, prop) AS "AM",
       pg_index_has_property('onek_hundred'::regclass, prop) AS "Index",
       pg_index_column_has_property('onek_hundred'::regclass, 1, prop) AS "Column"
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
WHERE a.amname = 'btree'
ORDER BY ord;
-- 清理测试数据（可选）
DROP INDEX onek_hundred;
DROP TABLE test_table;
-- 预期结果：
--        prop        | AM | Index | Column 
----------------------+----+-------+--------
-- asc                |    |       | t
-- desc               |    |       | f
-- nulls_first        |    |       | f
-- nulls_last         |    |       | t
-- orderable          |    |       | t
-- distance_orderable |    |       | f
-- returnable         |    |       | t
-- search_array       |    |       | t
-- search_nulls       |    |       | t
-- clusterable        |    | t     | 
-- index_scan         |    | t     | 
-- bitmap_scan        |    | t     | 
-- backward_scan      |    | t     | 
-- can_order          | t  |       | 
-- can_unique         | t  |       | 
-- can_multi_col      | t  |       | 
-- can_exclude        | t  |       | 
-- can_include        | t  |       | 
-- bogus              |    |       | 
-- (19 rows)