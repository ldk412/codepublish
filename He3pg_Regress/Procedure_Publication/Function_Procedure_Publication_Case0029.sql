-- @testpoint: Regress, Function, Procedure_Publication
-- @owner: huangwei
-- 验证表的 publication 属性
-- 预期结果：成功
--\d+ pub_test.testpub_nopk
--                              Table "pub_test.testpub_nopk"
--  Column |  Type   | Collation | Nullable | Default | Storage | Stats target | Description 
-- --------+---------+-----------+----------+---------+---------+--------------+-------------
--  foo    | integer |           |          |         | plain   |              | 
--  bar    | integer |           |          |         | plain   |              | 
-- Publications:
--     "testpib_ins_trunct"
--     "testpub_default"
--     "testpub_fortbl"
-- 验证表的 publication 属性
-- 预期结果：成功

-- 验证表的 publication 属性
-- 预期结果：成功

-- 获取表 pub_test.testpub_nopk 的基本信息
SELECT
    a.attname AS "Column",
    pg_catalog.format_type(a.atttypid, a.atttypmod) AS "Type",
    c.collname AS "Collation",
    a.attnotnull AS "Nullable",
    pg_get_expr(d.adbin, d.adrelid) AS "Default",
    a.attstorage AS "Storage",
    a.attstattarget AS "Stats target",
    col_description(a.attrelid, a.attnum) AS "Description"
FROM
    pg_catalog.pg_attribute a
        LEFT JOIN
    pg_catalog.pg_attrdef d ON a.attrelid = d.adrelid AND a.attnum = d.adnum
        LEFT JOIN
    pg_catalog.pg_collation c ON a.attcollation = c.oid
WHERE
        a.attrelid = 'pub_test.testpub_nopk'::regclass AND a.attnum > 0 AND NOT a.attisdropped
ORDER BY
    a.attnum;

-- 获取表 pub_test.testpub_nopk 的索引信息
SELECT
    t.relname AS "Index",
    pg_get_indexdef(i.indexrelid) AS "Definition"
FROM
    pg_index i
        JOIN
    pg_class t ON t.oid = i.indexrelid
WHERE
        i.indrelid = 'pub_test.testpub_nopk'::regclass;

-- 获取表 pub_test.testpub_nopk 所属的 publication 信息
SELECT
    p.pubname AS "Publication"
FROM
    pg_publication p
        JOIN
    pg_publication_tables pt ON p.pubname = pt.pubname
WHERE
        pt.schemaname = 'pub_test' AND pt.tablename = 'testpub_nopk';

-- 获取表 testpub_tbl1 的基本信息
SELECT
    a.attname AS "Column",
    pg_catalog.format_type(a.atttypid, a.atttypmod) AS "Type",
    c.collname AS "Collation",
    a.attnotnull AS "Nullable",
    pg_get_expr(d.adbin, d.adrelid) AS "Default",
    a.attstorage AS "Storage",
    a.attstattarget AS "Stats target",
    col_description(a.attrelid, a.attnum) AS "Description"
FROM
    pg_catalog.pg_attribute a
        LEFT JOIN
    pg_catalog.pg_attrdef d ON a.attrelid = d.adrelid AND a.attnum = d.adnum
        LEFT JOIN
    pg_catalog.pg_collation c ON a.attcollation = c.oid
WHERE
        a.attrelid = 'testpub_tbl1'::regclass AND a.attnum > 0 AND NOT a.attisdropped
ORDER BY
    a.attnum;

-- 获取表 testpub_tbl1 的索引信息
SELECT
    t.relname AS "Index",
    pg_get_indexdef(i.indexrelid) AS "Definition"
FROM
    pg_index i
        JOIN
    pg_class t ON t.oid = i.indexrelid
WHERE
        i.indrelid = 'testpub_tbl1'::regclass;

-- 获取表 testpub_tbl1 所属的 publication 信息
SELECT
    p.pubname AS "Publication"
FROM
    pg_publication p
        JOIN
    pg_publication_tables pt ON p.pubname = pt.pubname
WHERE
        pt.schemaname = 'public' AND pt.tablename = 'testpub_tbl1';
--\d+ testpub_tbl1
--                                                 Table "public.testpub_tbl1"
--  Column |  Type   | Collation | Nullable |                 Default                  | Storage  | Stats target | Description 
-- --------+---------+-----------+----------+------------------------------------------+----------+--------------+-------------
--  id     | integer |           | not null | nextval('testpub_tbl1_id_seq'::regclass) | plain    |              | 
--  data   | text    |           |          |                                          | extended |              | 
-- Indexes:
--     "testpub_tbl1_pkey" PRIMARY KEY, btree (id)
-- Publications:
--     "testpib_ins_trunct"
--     "testpub_default"
--     "testpub_fortbl"