-- @owner: guochongtao
-- @testpoint: List分区表中删除字段

--step1:创建list分区表;expect:成功
DROP TABLE IF EXISTS t_partition_list_0065;

CREATE TABLE t_partition_list_0065 (
    p_id   INT,
    p_name VARCHAR,
    p_age  INT
) PARTITION BY LIST (p_id);

CREATE TABLE t_partition_list_0065_p1 PARTITION OF t_partition_list_0065
    FOR VALUES IN (10);

CREATE TABLE t_partition_list_0065_p2 PARTITION OF t_partition_list_0065
    FOR VALUES IN (20);

CREATE TABLE t_partition_list_0065_p3 PARTITION OF t_partition_list_0065
    FOR VALUES IN (30);

-- Step 2: 插入数据
INSERT INTO t_partition_list_0065 VALUES (10, '张三', 25);
INSERT INTO t_partition_list_0065 VALUES (10, '张三', 26);
INSERT INTO t_partition_list_0065 VALUES (20, '张三', 27);
INSERT INTO t_partition_list_0065 VALUES (20, '张三', 28);

-- Step 3: 删除字段
ALTER TABLE t_partition_list_0065 DROP COLUMN IF EXISTS p_age;

-- Step 4: 查看分区数据
SELECT * FROM t_partition_list_0065 ORDER BY p_id ASC;

-- Step 5: 清理环境
DROP TABLE IF EXISTS t_partition_list_0065;
