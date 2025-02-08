-- @testpoint: Regress, Function, Executor_Hash_Part
-- @owner: zhongshikang 
-- 创建哈希分区表的分区
CREATE TABLE mchash1
  PARTITION OF mchash FOR VALUES WITH (MODULUS 4, REMAINDER 0);
-- 预期：成功创建分区