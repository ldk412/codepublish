-- @owner: guochongtao
-- @testpoint: 插入与分区键数据类型不一致的数据,合理报错

--step1:创建list分区;expect:成功
DROP TABLE IF EXISTS t_partition_list_0044;
CREATE TABLE t_partition_list_0044 (
    p_id INT,
    p_name VARCHAR,
    p_age INT
)
PARTITION BY LIST (p_id);

-- 创建具体的分区
CREATE TABLE t_partition_list_0044_p1 PARTITION OF t_partition_list_0044 FOR VALUES IN (10);

-- Step 2: 插入数据; expect:合理报错
INSERT INTO t_partition_list_0044 VALUES ('wang', 'wang', 20);

-- Step 3: 清理环境; expect:成功
DROP TABLE IF EXISTS t_partition_list_0044;
