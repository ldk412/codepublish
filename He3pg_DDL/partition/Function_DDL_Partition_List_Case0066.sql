-- @owner: guochongtao
-- @testpoint: List分区表结合like including comments参数

--step1:创建list分区表;expect:成功
DROP TABLE IF EXISTS t_partition_list_0066_01;

-- 创建分区表
CREATE TABLE t_partition_list_0066_01 (
    id            INT CONSTRAINT t_partition_list_0066_01_id_nn NOT NULL,
    use_filename  VARCHAR(20),
    filename      VARCHAR(255),
    text          VARCHAR(2000)
)
PARTITION BY LIST (id);

-- 创建分区
CREATE TABLE t_partition_list_0066_01_p1 PARTITION OF t_partition_list_0066_01 FOR VALUES IN (10);
CREATE TABLE t_partition_list_0066_01_p2 PARTITION OF t_partition_list_0066_01 FOR VALUES IN (20);

-- 添加注释
COMMENT ON TABLE t_partition_list_0066_01 IS 'This is a partitioned table';
COMMENT ON COLUMN t_partition_list_0066_01.id IS 'Primary key column';
COMMENT ON COLUMN t_partition_list_0066_01.use_filename IS 'User filename';
COMMENT ON COLUMN t_partition_list_0066_01.filename IS 'Full filename';
COMMENT ON COLUMN t_partition_list_0066_01.text IS 'Description text';

-- step2: 插入数据; expect: 成功
INSERT INTO t_partition_list_0066_01 VALUES (10, '李', '李四', '数学老师');

-- step3: 复制表结合LIKE INCLUDING COMMENTS参数; expect: 成功
CREATE TABLE t_partition_list_0066_02 (LIKE t_partition_list_0066_01 INCLUDING COMMENTS);

-- step4: 插入数据; expect: 成功
INSERT INTO t_partition_list_0066_02 VALUES (10, '李', '李四', '数学老师');

-- step5: 查看数据; expect: 成功
SELECT * FROM t_partition_list_0066_01;
SELECT * FROM t_partition_list_0066_02;

-- step6: 查看注释; expect: 成功
SELECT obj_description('t_partition_list_0066_02'::regclass);
SELECT col_description('t_partition_list_0066_02'::regclass, 1);
SELECT col_description('t_partition_list_0066_02'::regclass, 2);
SELECT col_description('t_partition_list_0066_02'::regclass, 3);
SELECT col_description('t_partition_list_0066_02'::regclass, 4);

-- step7: 清理环境; expect: 成功
DROP TABLE IF EXISTS t_partition_list_0066_01;
DROP TABLE IF EXISTS t_partition_list_0066_02;

