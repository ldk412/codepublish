-- @owner: guochongtao
-- @testpoint: 分区个数小于64时添加分区

--step1:.创建list分区表;expect:成功
DROP TABLE IF EXISTS t_partition_list_0046;
CREATE TABLE t_partition_list_0046 (
    p_id INT,
    p_name VARCHAR,
    p_age INT
)
PARTITION BY LIST (p_id);

-- 创建具体的分区
CREATE TABLE t_partition_list_0046_part_1 PARTITION OF t_partition_list_0046 FOR VALUES IN (10);
CREATE TABLE t_partition_list_0046_part_2 PARTITION OF t_partition_list_0046 FOR VALUES IN (20);
CREATE TABLE t_partition_list_0046_part_3 PARTITION OF t_partition_list_0046 FOR VALUES IN (30);

-- Step2: 添加分区; expect:成功
CREATE TABLE t_partition_list_0046_part_4 PARTITION OF t_partition_list_0046 FOR VALUES IN (40);

-- Step3: 查看分区表数据; expect:成功
SELECT inhrelid::regclass AS partition_name, 
       inhparent::regclass AS parent_table
FROM pg_inherits
WHERE inhparent = 't_partition_list_0046'::regclass
ORDER BY partition_name;

-- Step4: 清理环境; expect:成功
DROP TABLE t_partition_list_0046;

