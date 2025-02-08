-- @testpoint: Regress, Function, Subselect
-- @owner: zhangwenlin 
-- 测试哈希分区的查询，预期失败：哈希分区不支持此操作
SELECT * FROM hash_partition_test WHERE id IN (SELECT id FROM hash_partition_test WHERE id > 3); -- fail