-- @testpoint: Regress, Function, Storage_Amutils
-- @owner: huangwei
-- 测试不同索引类型的列属性，成功

DROP INDEX IF EXISTS onek_hundred;
DROP INDEX IF EXISTS hash_i4_index;
DROP INDEX IF EXISTS gcircleind;
DROP INDEX IF EXISTS sp_radix_ind;
DROP INDEX IF EXISTS botharrayidx;
DROP INDEX IF EXISTS brinidx;
DROP TABLE IF EXISTS test_table;
-- 创建测试表
CREATE TABLE test_table (
                            id INT PRIMARY KEY,
                            data TEXT,
                            circle circle,
                            array_col INT[],
                            point point
);

-- 插入一些测试数据
INSERT INTO test_table (id, data, circle, array_col, point)
VALUES
(1, 'test1', '<(0,0),1>', '{1,2,3}', '(0,0)'),
(2, 'test2', '<(1,1),2>', '{4,5,6}', '(1,1)');

-- 创建不同类型的索引
CREATE INDEX onek_hundred ON test_table USING btree (id);
CREATE INDEX hash_i4_index ON test_table USING hash (id);
CREATE INDEX gcircleind ON test_table USING gist (circle);
CREATE INDEX sp_radix_ind ON test_table USING spgist (point);
CREATE INDEX botharrayidx ON test_table USING gin (array_col);
CREATE INDEX brinidx ON test_table USING brin (id);

SELECT prop,
       pg_index_column_has_property('onek_hundred'::regclass, 1, prop) AS btree,
       pg_index_column_has_property('hash_i4_index'::regclass, 1, prop) AS hash,
       pg_index_column_has_property('gcircleind'::regclass, 1, prop) AS gist,
       pg_index_column_has_property('sp_radix_ind'::regclass, 1, prop) AS spgist,
       pg_index_column_has_property('botharrayidx'::regclass, 1, prop) AS gin,
       pg_index_column_has_property('brinidx'::regclass, 1, prop) AS brin
FROM unnest(array['asc', 'desc', 'nulls_first', 'nulls_last',
                  'orderable', 'distance_orderable', 'returnable',
                  'search_array', 'search_nulls',
                  'bogus']::text[])
     WITH ORDINALITY AS u(prop, ord)
ORDER BY ord;

-- 清理测试数据（可选）
DROP INDEX onek_hundred;
DROP INDEX hash_i4_index;
DROP INDEX gcircleind;
DROP INDEX sp_radix_ind;
DROP INDEX botharrayidx;
DROP INDEX brinidx;
DROP TABLE test_table;
-- 预期结果：
--        prop        | btree | hash | gist | spgist | gin | brin 
----------------------+-------+------+------+--------+-----+------
-- asc                | t     | f    | f    | f      | f   | f
-- desc               | f     | f    | f    | f      | f   | f
-- nulls_first        | f     | f    | f    | f      | f   | f
-- nulls_last         | t     | f    | f    | f      | f   | f
-- orderable          | t     | f    | f    | f      | f   | f
-- distance_orderable | f     | f    | t    | f      | f   | f
-- returnable         | t     | f    | f    | t      | f   | f
-- search_array       | t     | f    | f    | f      | f   | f
-- search_nulls       | t     | f    | t    | t      | f   | t
-- bogus              |       |      |      |        |     | 
-- (10 rows)