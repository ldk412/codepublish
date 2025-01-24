-- @owner: guochongtao
-- @testpoint: 分区表的数据迁移到普通表

--step1:创建范围分区表;  expect:成功
-- Step 1: 创建范围分区表; expect:成功
-- Step 1: 创建范围分区表; expect:成功
-- Step 1: 创建范围分区表; expect:成功
DROP TABLE IF EXISTS t_partition_0080_01;

CREATE TABLE t_partition_0080_01 (
    c_id INT,
    c_name VARCHAR(32)
)
PARTITION BY RANGE (c_id);

-- 创建具体的分区
CREATE TABLE t_partition_0080_01_p1 PARTITION OF t_partition_0080_01
FOR VALUES FROM (MINVALUE) TO (101);

CREATE TABLE t_partition_0080_01_p2 PARTITION OF t_partition_0080_01
FOR VALUES FROM (101) TO (201);

CREATE TABLE t_partition_0080_01_p3 PARTITION OF t_partition_0080_01
FOR VALUES FROM (201) TO (301);

-- Step 2: 插入数据; expect:成功
INSERT INTO t_partition_0080_01
SELECT generate_series(1, 300), 'ab';

-- Step 3: 创建普通表; expect:成功
DROP TABLE IF EXISTS t_partition_0080_02;
CREATE TABLE t_partition_0080_02 (LIKE t_partition_0080_01 INCLUDING ALL);

-- Step 4: 分区表的数据迁移到普通表; expect:成功
-- 手动将分区 p1 的数据插入到普通表中
INSERT INTO t_partition_0080_02
SELECT * FROM t_partition_0080_01_p1;

-- 可选：删除分区 p1 中的数据（如果需要）
TRUNCATE TABLE t_partition_0080_01_p1;

-- Step 5: 查看普通表数据; expect:成功
SELECT COUNT(*) FROM t_partition_0080_02;

-- Step 6: 清理环境; expect:成功
DROP TABLE t_partition_0080_01 CASCADE;
DROP TABLE t_partition_0080_02 CASCADE;