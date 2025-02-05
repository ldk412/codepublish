-- @owner: guochongtao
-- @testpoint: List分区表结合like including all参数

--step1:创建list分区表;expect:成功
DROP TABLE IF EXISTS t_partition_list_0057_01;

CREATE TABLE t_partition_list_0057_01 (
    id           NUMERIC(7) NOT NULL,
    use_filename VARCHAR(20),
    filename     VARCHAR(255),
    text         VARCHAR(2000)
) PARTITION BY LIST (id);

CREATE TABLE t_partition_list_0057_01_p1 PARTITION OF t_partition_list_0057_01
    FOR VALUES IN (10) WITH (fillfactor = 50);

CREATE TABLE t_partition_list_0057_01_p2 PARTITION OF t_partition_list_0057_01
    FOR VALUES IN (20) WITH (fillfactor = 50);

-- Step 2: 插入数据
INSERT INTO t_partition_list_0057_01 VALUES (10, '李', '李四', '数学老师');

-- Step 3: 复制表结合 like including all 参数
CREATE TABLE t_partition_list_0057_02 (LIKE t_partition_list_0057_01 INCLUDING all);

-- Step 4: 插入数据
INSERT INTO t_partition_list_0057_02 VALUES (10, '李', '李四', '数学老师');

-- Step 5: 清理环境
DROP TABLE IF EXISTS t_partition_list_0057_01;
DROP TABLE IF EXISTS t_partition_list_0057_02;