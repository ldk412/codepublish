-- @testpoint: Regress, Function, DDL_Boolean
-- @owner: lidiankun

--测试用例29: 测试布尔值在分区表的默认分区中的使用。预期结果：成功
--Step 1: 创建一个分区表，使用布尔值作为分区键，并创建默认分区
CREATE TABLE test_partition_default_table (b bool) PARTITION BY LIST (b);
CREATE TABLE test_partition_default_true PARTITION OF test_partition_default_table FOR VALUES IN (true);
CREATE TABLE test_partition_default_false PARTITION OF test_partition_default_table FOR VALUES IN (false);
CREATE TABLE test_partition_default_other PARTITION OF test_partition_default_table DEFAULT;

--Step 2: 插入数据并查询
INSERT INTO test_partition_default_table (b) VALUES (true), (false), (NULL);
SELECT * FROM test_partition_default_table;



