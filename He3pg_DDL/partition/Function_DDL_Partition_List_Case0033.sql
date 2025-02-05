-- @owner: guochongtao
-- @testpoint: 创建普通list分区表，结合函数

--step1:创建list分区表,expect成功
DROP TABLE IF EXISTS t_partition_list_0033;
CREATE TABLE t_partition_list_0033 (
    p_id INT,
    p_name VARCHAR,
    p_age INT
)
PARTITION BY LIST (p_id);

-- 创建具体的分区
CREATE TABLE t_partition_list_0033_p1 PARTITION OF t_partition_list_0033 FOR VALUES IN (10);
CREATE TABLE t_partition_list_0033_p2 PARTITION OF t_partition_list_0033 FOR VALUES IN (20);
CREATE TABLE t_partition_list_0033_p3 PARTITION OF t_partition_list_0033 FOR VALUES IN (30);
CREATE TABLE t_partition_list_0033_p4 PARTITION OF t_partition_list_0033 FOR VALUES IN (40);

-- Step 2: 创建函数, expect:成功
CREATE OR REPLACE FUNCTION insert_partition_list()
RETURNS VOID
AS $$
DECLARE
    insert_str TEXT;
BEGIN
    FOR i IN 0..5 LOOP
        INSERT INTO t_partition_list_0033 (p_id, p_name, p_age) VALUES (10, 'Alice', 25);
        INSERT INTO t_partition_list_0033 (p_id, p_name, p_age) VALUES (20, 'Bob', 30);
        INSERT INTO t_partition_list_0033 (p_id, p_name, p_age) VALUES (30, 'Charlie', 35);
    END LOOP;
END;
$$ LANGUAGE plpgsql;
/

-- Step 3: 调用函数，向分区表中插入数据, expect:成功
SELECT insert_partition_list();

-- Step 4: 查看表中的数据, expect:成功
SELECT * FROM t_partition_list_0033 ORDER BY p_id ASC;

-- Step 5: 清理环境, expect:成功
DROP TABLE t_partition_list_0033;
DROP FUNCTION insert_partition_list();
