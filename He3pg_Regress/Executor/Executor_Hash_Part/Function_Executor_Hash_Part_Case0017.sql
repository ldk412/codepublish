-- @testpoint: Regress, Function, Executor_Hash_Part
-- @owner: zhongshikang 
-- 创建带有多个整数分区列的表
CREATE TABLE mcinthash (a int, b int, c jsonb)
  PARTITION BY HASH (a part_test_int4_ops, b part_test_int4_ops);
-- 预期：成功创建表