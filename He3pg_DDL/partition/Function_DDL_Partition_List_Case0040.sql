-- @owner: guochongtao
-- @testpoint: list分区表上以update方式创建触发器

--step1：创建list分区表,expect成功
DROP TABLE IF EXISTS t_partition_list_0040_01;
CREATE TABLE t_partition_list_0040_01 (
    p_id INT,
    p_name VARCHAR
)
PARTITION BY LIST (p_id);

-- 创建具体的分区
CREATE TABLE t_partition_list_0040_01_p1 PARTITION OF t_partition_list_0040_01 FOR VALUES IN (10);
CREATE TABLE t_partition_list_0040_01_p2 PARTITION OF t_partition_list_0040_01 FOR VALUES IN (20);
CREATE TABLE t_partition_list_0040_01_p3 PARTITION OF t_partition_list_0040_01 FOR VALUES IN (30);
CREATE TABLE t_partition_list_0040_01_p4 PARTITION OF t_partition_list_0040_01 FOR VALUES IN (40);

-- Step 2: 创建普通表, expect:成功
DROP TABLE IF EXISTS t_partition_list_0040_02;
CREATE TABLE t_partition_list_0040_02 (
    p_id INT,
    p_name VARCHAR
);

-- Step 3: 向 list 分区表中插入数据, expect:成功
DO $$
BEGIN
    FOR i IN 1..3 LOOP
        INSERT INTO t_partition_list_0040_01 (p_id, p_name) VALUES (10, 'Alice');
        INSERT INTO t_partition_list_0040_01 (p_id, p_name) VALUES (20, 'Bob');
        INSERT INTO t_partition_list_0040_01 (p_id, p_name) VALUES (30, 'Charlie');
        INSERT INTO t_partition_list_0040_01 (p_id, p_name) VALUES (40, 'David');
    END LOOP;
END;
$$;
/

-- Step 4: 向普通表中插入数据, expect:成功
INSERT INTO t_partition_list_0040_02 (p_id, p_name) VALUES (10, 'Wang');

-- Step 5: 创建触发器函数, expect:成功
CREATE OR REPLACE FUNCTION update_func() RETURNS TRIGGER AS $$
BEGIN
    UPDATE t_partition_list_0040_02 SET p_name = 'Zhangsan' WHERE p_id = 10;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;
/

-- Step 6: 创建 UPDATE 触发器, expect:成功
CREATE TRIGGER update_trigger
AFTER UPDATE ON t_partition_list_0040_01
FOR EACH ROW
EXECUTE FUNCTION update_func();

-- Step 7: 更新数据, expect:成功
UPDATE t_partition_list_0040_01 SET p_name = 'Zhangsan' WHERE p_id = 10;

-- Step 8: 查看触发器是否生效, expect:成功
SELECT * FROM t_partition_list_0040_01 ORDER BY p_id ASC;
SELECT * FROM t_partition_list_0040_02 ORDER BY p_id ASC;

-- Step 9: 清理环境, expect:成功
DROP TABLE IF EXISTS t_partition_list_0040_01;
DROP TABLE IF EXISTS t_partition_list_0040_02;
DROP FUNCTION IF EXISTS update_func();


