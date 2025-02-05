-- @owner: guochongtao
-- @testpoint: 创建list分区表，验证分区表支持的数据类型（位串类型），验证分区键不支持的数据类型（位串类型），部分测试点合理报错

--step1:创建list分区表，支持的数据类型bit(3);expect:成功
DROP TABLE IF EXISTS t_partition_list_0042_01;
CREATE TABLE t_partition_list_0042_01 (
    p_id INT,
    p_name VARCHAR,
    p_bit BIT(3)
)
PARTITION BY LIST (p_id);

-- 创建具体的分区
CREATE TABLE t_partition_list_0042_01_p1 PARTITION OF t_partition_list_0042_01 FOR VALUES IN (10);
CREATE TABLE t_partition_list_0042_01_p2 PARTITION OF t_partition_list_0042_01 FOR VALUES IN (20);
CREATE TABLE t_partition_list_0042_01_p3 PARTITION OF t_partition_list_0042_01 FOR VALUES IN (30);

-- Step 2: 创建分区表，分区键不支持的数据类型 bit(3); expect:合理报错
DROP TABLE IF EXISTS t_partition_list_0042_02;
CREATE TABLE t_partition_list_0042_02 (
    p_id INT,
    p_name VARCHAR,
    p_bit BIT(3)
)
PARTITION BY LIST (p_bit);

-- 创建具体的分区
CREATE TABLE t_partition_list_0042_02_p1 PARTITION OF t_partition_list_0042_02 FOR VALUES IN (10);
CREATE TABLE t_partition_list_0042_02_p2 PARTITION OF t_partition_list_0042_02 FOR VALUES IN (20);
CREATE TABLE t_partition_list_0042_02_p3 PARTITION OF t_partition_list_0042_02 FOR VALUES IN (30);

-- Step 3: 清理环境; expect:成功
DROP TABLE IF EXISTS t_partition_list_0042_01;
DROP TABLE IF EXISTS t_partition_list_0042_02;

