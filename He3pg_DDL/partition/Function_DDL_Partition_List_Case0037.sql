-- @owner: guochongtao
-- @testpoint: list分区表创建部分索引(psort),合理报错

--step1:创建list分区表,expect成功
DROP TABLE IF EXISTS t_partition_list_0037;
CREATE TABLE t_partition_list_0037 (
    p_id INT,
    p_name VARCHAR,
    p_age INT
)
PARTITION BY LIST (p_id);

-- 创建具体的分区
CREATE TABLE t_partition_list_0037_p1 PARTITION OF t_partition_list_0037 FOR VALUES IN (10);
CREATE TABLE t_partition_list_0037_p2 PARTITION OF t_partition_list_0037 FOR VALUES IN (20);
CREATE TABLE t_partition_list_0037_p3 PARTITION OF t_partition_list_0037 FOR VALUES IN (30);
CREATE TABLE t_partition_list_0037_p4 PARTITION OF t_partition_list_0037 FOR VALUES IN (40);

-- Step2: 插入数据, expect:成功
DO $$
BEGIN
    FOR i IN 1..20 LOOP
        INSERT INTO t_partition_list_0037 (p_id, p_name, p_age) VALUES (10, 'Alice', 25);
        INSERT INTO t_partition_list_0037 (p_id, p_name, p_age) VALUES (20, 'Bob', 30);
        INSERT INTO t_partition_list_0037 (p_id, p_name, p_age) VALUES (30, 'Charlie', 35);
        INSERT INTO t_partition_list_0037 (p_id, p_name, p_age) VALUES (40, 'David', 40);
    END LOOP;
END;
$$;
/

-- Step3: 创建部分索引 psrot 索引, expect:失败
DROP INDEX IF EXISTS partition_index_01;
CREATE INDEX partition_index_01 ON t_partition_list_0037 USING psort (p_id) WHERE p_id = 10;

-- Step4: 清理数据, expect:成功
DROP TABLE IF EXISTS t_partition_list_0037;

