-- @owner: guochongtao
-- @testpoint: 修改分区键字段类型，合理报错

--step1:创建list分区表;expect:成功
DROP TABLE IF EXISTS t_partition_list_0027;
CREATE TABLE t_partition_list_0027 (
    p_id INT,
    p_name VARCHAR,
    p_bit BIT(3)
)
PARTITION BY LIST (p_id);

-- 创建具体的分区
CREATE TABLE t_partition_list_0027_p1 PARTITION OF t_partition_list_0027 FOR VALUES IN (10);
CREATE TABLE t_partition_list_0027_p2 PARTITION OF t_partition_list_0027 FOR VALUES IN (20);
CREATE TABLE t_partition_list_0027_p3 PARTITION OF t_partition_list_0027 FOR VALUES IN (30);

-- Step2: 修改分区键数据类型; expect:合理报错
ALTER TABLE t_partition_list_0027 ALTER COLUMN p_id TYPE CHAR;

-- Step3: 清理环境, expect:成功
DROP TABLE t_partition_list_0027;
