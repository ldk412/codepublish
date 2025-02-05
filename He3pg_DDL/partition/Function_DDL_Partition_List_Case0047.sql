-- @owner: guochongtao
-- @testpoint: List分区表结合like including indexes

--step1:创建list分区表;expect:成功
DROP TABLE IF EXISTS t_partition_list_0047_01;
CREATE TABLE t_partition_list_0047_01 (
    id INT CONSTRAINT pk_0047 PRIMARY KEY,
    use_filename VARCHAR(20),
    filename VARCHAR(255),
    text VARCHAR(2000)
)
PARTITION BY LIST (id);

-- 创建具体的分区
CREATE TABLE t_partition_list_0047_01_p1 PARTITION OF t_partition_list_0047_01 FOR VALUES IN (10);
CREATE TABLE t_partition_list_0047_01_p2 PARTITION OF t_partition_list_0047_01 FOR VALUES IN (20);

-- Step 2: 插入数据; expect:成功
INSERT INTO t_partition_list_0047_01 VALUES (10, '李', '李四', '数学老师');

-- Step 3: 复制表结合 LIKE INCLUDING INDEXES 参数
DROP TABLE IF EXISTS t_partition_list_0047_02;
-- 尝试使用 LIKE INCLUDING INDEXES 创建表
CREATE TABLE t_partition_list_0047_02 (LIKE t_partition_list_0047_01 INCLUDING INDEXES);

-- Step 4: 清理环境; expect:成功
DROP TABLE IF EXISTS t_partition_list_0047_01;
DROP TABLE IF EXISTS t_partition_list_0047_02;
