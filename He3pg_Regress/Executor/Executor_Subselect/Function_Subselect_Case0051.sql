-- @testpoint: Regress, Function, Subselect
-- @owner: zhangwenlin
DROP TABLE IF EXISTS hash_partition_test;
CREATE TEMP TABLE hash_partition_test (id int PRIMARY KEY);
INSERT INTO hash_partition_test VALUES (1), (2), (3), (4), (5);
-- 测试哈希分区的查询，预期失败：哈希分区不支持此操作
SELECT * FROM hash_partition_test WHERE id IN (SELECT id FROM hash_partition_test WHERE id > 3); -- fail