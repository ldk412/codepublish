-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例123：检查多列范围分区表的 minvalue/maxvalue 约束，成功
CREATE TABLE mcrparted (a text, b int) PARTITION BY RANGE (a, b);
CREATE TABLE mcrparted1_lt_b PARTITION OF mcrparted FOR VALUES FROM (MINVALUE, MINVALUE) TO ('b', MINVALUE);
CREATE TABLE mcrparted2_b PARTITION OF mcrparted FOR VALUES FROM ('b', MINVALUE) TO ('c', MINVALUE);
CREATE TABLE mcrparted3_c_to_common PARTITION OF mcrparted FOR VALUES FROM ('c', MINVALUE) TO ('common', MINVALUE);
CREATE TABLE mcrparted4_common_lt_0 PARTITION OF mcrparted FOR VALUES FROM ('common', MINVALUE) TO ('common', 0);
CREATE TABLE mcrparted5_common_0_to_10 PARTITION OF mcrparted FOR VALUES FROM ('common', 0) TO ('common', 10);
CREATE TABLE mcrparted6_common_ge_10 PARTITION OF mcrparted FOR VALUES FROM ('common', 10) TO ('common', MAXVALUE);
CREATE TABLE mcrparted7_gt_common_lt_d PARTITION OF mcrparted FOR VALUES FROM ('common', MAXVALUE) TO ('d', MINVALUE);
CREATE TABLE mcrparted8_ge_d PARTITION OF mcrparted FOR VALUES FROM ('d', MINVALUE) TO (MAXVALUE, MAXVALUE);

\d+ mcrparted
-- 预期结果：
--                                  Table "public.mcrparted"
--  Column |  Type   | Collation | Nullable | Default | Storage  | Stats target | Description 
-- --------+---------+-----------+----------+---------+----------+--------------+-------------
--  a      | text    |           |          |         | extended |              | 
--  b      | integer |           |          |         | plain    |              | 
-- Partition key: RANGE (a, b)
-- Partitions: mcrparted1_lt_b FOR VALUES FROM (MINVALUE, MINVALUE) TO ('b', MINVALUE),
--             mcrparted2_b FOR VALUES FROM ('b', MINVALUE) TO ('c', MINVALUE),
--             mcrparted3_c_to_common FOR VALUES FROM ('c', MINVALUE) TO ('common', MINVALUE),
--             mcrparted4_common_lt_0 FOR VALUES FROM ('common', MINVALUE) TO ('common', 0),
--             mcrparted5_common_0_to_10 FOR VALUES FROM ('common', 0) TO ('common', 10),
--             mcrparted6_common_ge_10 FOR VALUES FROM ('common', 10) TO ('common', MAXVALUE),
--             mcrparted7_gt_common_lt_d FOR VALUES FROM ('common', MAXVALUE) TO ('d', MINVALUE),
--             mcrparted8_ge_d FOR VALUES FROM ('d', MINVALUE) TO (MAXVALUE, MAXVALUE)

\d+ mcrparted1_lt_b
-- 预期结果：
--                               Table "public.mcrparted1_lt_b"
--  Column |  Type   | Collation | Nullable | Default | Storage  | Stats target | Description 
-- --------+---------+-----------+----------+---------+----------+--------------+-------------
--  a      | text    |           |          |         | extended |              | 
--  b      | integer |           |          |         | plain    |              | 
-- Partition of: mcrparted FOR VALUES FROM (MINVALUE, MINVALUE) TO ('b', MINVALUE)
-- Partition constraint: ((a IS NOT NULL) AND (b IS NOT NULL) AND (a < 'b'::text))

\d+ mcrparted2_b
-- 预期结果：
--                                 Table "public.mcrparted2_b"
--  Column |  Type   | Collation | Nullable | Default | Storage  | Stats target | Description 
-- --------+---------+-----------+----------+---------+----------+--------------+-------------
--  a      | text    |           |          |         | extended |              | 
--  b      | integer |           |          |         | plain    |              | 
-- Partition of: mcrparted FOR VALUES FROM ('b', MINVALUE) TO ('c', MINVALUE)
-- Partition constraint: ((a IS NOT NULL) AND (b IS NOT NULL) AND (a >= 'b'::text) AND (a < 'c'::text))

\d+ mcrparted3_c_to_common
-- 预期结果：
--                            Table "public.mcrparted3_c_to_common"
--  Column |  Type   | Collation | Nullable | Default | Storage  | Stats target | Description 
-- --------+---------+-----------+----------+---------+----------+--------------+-------------
--  a      | text    |           |          |         | extended |              | 
--  b      | integer |           |          |         | plain    |              | 
-- Partition of: mcrparted FOR VALUES FROM ('c', MINVALUE) TO ('common', MINVALUE)
-- Partition constraint: ((a IS NOT NULL) AND (b IS NOT NULL) AND (a >= 'c'::text) AND (a < 'common'::text))

\d+ mcrparted4_common_lt_0
-- 预期结果：
--                            Table "public.mcrparted4_common_lt_0"
--  Column |  Type   | Collation | Nullable | Default | Storage  | Stats target | Description 
-- --------+---------+-----------+----------+---------+----------+--------------+-------------
--  a      | text    |           |          |         | extended |              | 
--  b      | integer |           |          |         | plain    |              | 
-- Partition of: mcrparted FOR VALUES FROM ('common', MINVALUE) TO ('common', 0)
-- Partition constraint: ((a IS NOT NULL) AND (b IS NOT NULL) AND (a = 'common'::text) AND (b < 0))

\d+ mcrparted5_common_0_to_10
-- 预期结果：
--                          Table "public.mcrparted5_common_0_to_10"
--  Column |  Type   | Collation | Nullable | Default | Storage  | Stats target | Description 
-- --------+---------+-----------+----------+---------+----------+--------------+-------------
--  a      | text    |           |          |         | extended |              | 
--  b      | integer |           |          |         | plain    |              | 
-- Partition of: mcrparted FOR VALUES FROM ('common', 0) TO ('common', 10)
-- Partition constraint: ((a IS NOT NULL) AND (b IS NOT NULL) AND (a = 'common'::text) AND (b >= 0) AND (b < 10))

\d+ mcrparted6_common_ge_10
-- 预期结果：
--                           Table "public.mcrparted6_common_ge_10"
--  Column |  Type   | Collation | Nullable | Default | Storage  | Stats target | Description 
-- --------+---------+-----------+----------+---------+----------+--------------+-------------
--  a      | text    |           |          |         | extended |              | 
--  b      | integer |           |          |         | plain    |              | 
-- Partition of: mcrparted FOR VALUES FROM ('common', 10) TO ('common', MAXVALUE)
-- Partition constraint: ((a IS NOT NULL) AND (b IS NOT NULL) AND (a = 'common'::text) AND (b >= 10))

\d+ mcrparted7_gt_common_lt_d
-- 预期结果：
--                          Table "public.mcrparted7_gt_common_lt_d"
--  Column |  Type   | Collation | Nullable | Default | Storage  | Stats target | Description 
-- --------+---------+-----------+----------+---------+----------+--------------+-------------
--  a      | text    |           |          |         | extended |              | 
--  b      | integer |           |          |         | plain    |              | 
-- Partition of: mcrparted FOR VALUES FROM ('common', MAXVALUE) TO ('d', MINVALUE)
-- Partition constraint: ((a IS NOT NULL) AND (b IS NOT NULL) AND (a > 'common'::text) AND (a < 'd'::text))

\d+ mcrparted8_ge_d
-- 预期结果：
--                               Table "public.mcrparted8_ge_d"
--  Column |  Type   | Collation | Nullable | Default | Storage  | Stats target | Description 
-- --------+---------+-----------+----------+---------+----------+--------------+-------------
--  a      | text    |           |          |         | extended |              | 
--  b      | integer |           |          |         | plain    |              | 
-- Partition of: mcrparted FOR VALUES FROM ('d', MINVALUE) TO (MAXVALUE, MAXVALUE)
-- Partition constraint: ((a IS NOT NULL) AND (b IS NOT NULL) AND (a >= 'd'::text))


