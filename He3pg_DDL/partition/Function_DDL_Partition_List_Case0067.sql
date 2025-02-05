-- @owner: guochongtao
-- @testpoint: List分区表结合like including all

--step1:创建list分区表;expect:成功
DROP TABLE IF EXISTS t_partition_list_0067_01;

-- 创建分区表
CREATE TABLE t_partition_list_0067_01 (
    id            INT CONSTRAINT t_partition_list_0067_01_id_nn NOT NULL,
    use_filename  VARCHAR(20),
    filename      VARCHAR(255),
    text          VARCHAR(2000)
)
PARTITION BY LIST (id);

-- 创建分区
CREATE TABLE t_partition_list_0067_01_p1 PARTITION OF t_partition_list_0067_01 FOR VALUES IN (10);
CREATE TABLE t_partition_list_0067_01_p2 PARTITION OF t_partition_list_0067_01 FOR VALUES IN (20);

-- step2: 插入数据; expect: 成功
INSERT INTO t_partition_list_0067_01 VALUES (10, '李', '李四', '数学老师');

-- step3: 复制表结合LIKE INCLUDING ALL参数
CREATE TABLE t_partition_list_0067_02 (LIKE t_partition_list_0067_01 INCLUDING ALL);

-- step4: 清理环境; expect: 成功
DROP TABLE IF EXISTS t_partition_list_0067_01;
DROP TABLE IF EXISTS t_partition_list_0067_02;

