-- @testpoint: Regress, Function, DQL_Select
-- @owner: zhangrongzhen 
-- 测试用例44：测试分区表，成功
CREATE TABLE list_parted_tbl (a int, b int) PARTITION BY LIST (a);
CREATE TABLE list_parted_tbl1 PARTITION OF list_parted_tbl
  FOR VALUES IN (1) PARTITION BY LIST (b);
EXPLAIN (COSTS OFF) SELECT * FROM list_parted_tbl;
-- 预期结果：返回分区表的查询计划

