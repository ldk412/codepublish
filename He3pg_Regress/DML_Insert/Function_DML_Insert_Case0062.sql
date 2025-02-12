-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例62：测试 \d+ 输出，成功
\d+ list_parted
-- 预期结果：
--                                Table "public.list_parted"
--  Column |  Type   | Collation | Nullable | Default | Storage  | Stats target | Description 
-- --------+---------+-----------+----------+---------+----------+--------------+-------------
--  a      | text    |           |          |         | extended |              | 
--  b      | integer |           |          |         | plain    |              | 
-- Partition key: LIST (lower(a))
-- Partitions: part_aa_bb FOR VALUES IN ('aa', 'bb'),
--             part_cc_dd FOR VALUES IN ('cc', 'dd'),
--             part_ee_ff FOR VALUES IN ('ee', 'ff'), PARTITIONED,
--             part_gg FOR VALUES IN ('gg'), PARTITIONED,
--             part_null FOR VALUES IN (NULL),
--             part_xx_yy FOR VALUES IN ('xx', 'yy'), PARTITIONED,
--             part_default DEFAULT, PARTITIONED

