-- @owner: guochongtao
-- @testpoint: 创建普通list分区表，结合存储过程

-- Step 1: 创建 list 分区表, expect:成功
DROP TABLE IF EXISTS t_partition_list_0032;
CREATE TABLE t_partition_list_0032 (
    p_id INT,
    p_name VARCHAR,
    p_age INT
)
PARTITION BY LIST (p_id);

-- 创建具体的分区
CREATE TABLE t_partition_list_0032_p1 PARTITION OF t_partition_list_0032 FOR VALUES IN (10);
CREATE TABLE t_partition_list_0032_p2 PARTITION OF t_partition_list_0032 FOR VALUES IN (20);
CREATE TABLE t_partition_list_0032_p3 PARTITION OF t_partition_list_0032 FOR VALUES IN (30);
CREATE TABLE t_partition_list_0032_p4 PARTITION OF t_partition_list_0032 FOR VALUES IN (40);

-- Step 2: 创建存储过程, expect:成功
CREATE OR REPLACE PROCEDURE insert_partition_list()
LANGUAGE plpgsql
AS $$
DECLARE
    insert_str TEXT;
BEGIN
    FOR i IN 0..5 LOOP
        INSERT INTO t_partition_list_0032 (p_id, p_name, p_age) VALUES (10, 'Alice', 25);
        INSERT INTO t_partition_list_0032 (p_id, p_name, p_age) VALUES (20, 'Bob', 30);
        INSERT INTO t_partition_list_0032 (p_id, p_name, p_age) VALUES (30, 'Charlie', 35);
    END LOOP;
END;
$$;
/

-- Step 3: 调用存储过程，向分区表中插入数据, expect:成功
CALL insert_partition_list();

-- Step 4: 查看表中的数据, expect:成功
SELECT * FROM t_partition_list_0032 ORDER BY p_id ASC;

-- Step 5: 清理环境, expect:成功
DROP TABLE t_partition_list_0032;
DROP PROCEDURE insert_partition_list();
