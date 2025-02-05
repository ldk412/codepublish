-- @owner: guochongtao
-- @testpoint: List分区表中删除字段

--step1:创建list分区表;expect:成功
DROP TABLE IF EXISTS t_partition_list_0065;

-- 创建分区表
CREATE TABLE t_partition_list_0065 (
    p_id   INT,
    p_name VARCHAR(50),
    p_age  INT
)
PARTITION BY LIST (p_id);

-- 创建分区
CREATE TABLE t_partition_list_0065_p1 PARTITION OF t_partition_list_0065 FOR VALUES IN (10);
CREATE TABLE t_partition_list_0065_p2 PARTITION OF t_partition_list_0065 FOR VALUES IN (20);
CREATE TABLE t_partition_list_0065_p3 PARTITION OF t_partition_list_0065 FOR VALUES IN (30);

-- step3: 插入数据; expect: 成功
INSERT INTO t_partition_list_0065 VALUES (10, '张三', 25);
INSERT INTO t_partition_list_0065 VALUES (10, '张三', 26);
INSERT INTO t_partition_list_0065 VALUES (20, '张三', 27);
INSERT INTO t_partition_list_0065 VALUES (20, '张三', 28);

-- step4: 删除字段; expect: 成功
ALTER TABLE t_partition_list_0065 DROP COLUMN IF EXISTS p_age;

-- step6: 查看分区数据; expect: 成功
SELECT * FROM t_partition_list_0065 ORDER BY p_id ASC;

-- step7: 清理环境; expect: 成功
DROP TABLE IF EXISTS t_partition_list_0065;





