-- @owner: guochongtao
-- @testpoint: List分区表结合LIKE INCLUDING PARTITION参数合理报错

-- Step 1: 创建 list 分区表; expect:成功
DROP TABLE IF EXISTS t_partition_list_0016_01;
CREATE TABLE t_partition_list_0016_01 (
    id                         INT CONSTRAINT t_partition_list_0016_01_id_nn NOT NULL,
    use_filename               VARCHAR(20),
    filename                   VARCHAR(255),
    text                       VARCHAR(2000)
)
PARTITION BY LIST (id);

-- 创建具体的分区
CREATE TABLE t_partition_list_0016_01_p1 PARTITION OF t_partition_list_0016_01
FOR VALUES IN (10);

CREATE TABLE t_partition_list_0016_01_p2 PARTITION OF t_partition_list_0016_01
FOR VALUES IN (20);

-- Step 2: 插入数据; expect:成功
INSERT INTO t_partition_list_0016_01 VALUES (10, '张三', '数学', '老师');
INSERT INTO t_partition_list_0016_01 VALUES (20, '张三', '数学', '老师');

-- Step 3: 复制表结合 LIKE INCLUDING PARTITION 参数; expect:合理报错
DROP TABLE IF EXISTS t_partition_list_0016_02;
-- 尝试复制表结构，包括分区信息，合理报错
CREATE TABLE t_partition_list_0016_02 (LIKE t_partition_list_0016_01 INCLUDING PARTITION);

-- Step 4: 清理环境; expect:成功
DROP TABLE IF EXISTS t_partition_list_0016_01;
DROP TABLE IF EXISTS t_partition_list_0016_02;


