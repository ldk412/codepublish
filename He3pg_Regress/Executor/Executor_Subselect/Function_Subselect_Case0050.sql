-- @testpoint: Regress, Function, Subselect
-- @owner: zhangwenlin 
-- 测试哈希分区的查询，成功
CREATE TEMP TABLE hash_partition_test (id int PRIMARY KEY);
INSERT INTO hash_partition_test VALUES (1), (2), (3), (4), (5);

CREATE INDEX hash_partition_index ON hash_partition_test USING HASH (id);

SELECT * FROM hash_partition_test WHERE id = 1;