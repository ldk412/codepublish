-- @testpoint: Regress, Function, DDL_Boolean
-- @owner: lidiankun

--测试用例21: 测试布尔值在分区表中的使用。预期结果：成功
--Step 1: 创建一个分区表，使用布尔值作为分区键
CREATE TABLE test_partition_table (b bool) PARTITION BY LIST (b);

--Step 2: 创建分区
CREATE TABLE test_partition_true PARTITION OF test_partition_table FOR VALUES IN (true);
CREATE TABLE test_partition_false PARTITION OF test_partition_table FOR VALUES IN (false);

--Step 3: 插入数据并查询
INSERT INTO test_partition_table (b) VALUES (true), (false);
SELECT * FROM test_partition_table;



