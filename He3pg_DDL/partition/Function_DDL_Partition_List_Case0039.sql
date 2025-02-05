-- @owner: guochongtao
-- @testpoint: list分区表上以insert方式创建触发器

--step1：创建list分区表,expect成功
DROP TABLE IF EXISTS t_partition_list_0039_01;
CREATE TABLE t_partition_list_0039_01 (
    p_id INT
)
PARTITION BY LIST (p_id);

-- 创建具体的分区
CREATE TABLE t_partition_list_0039_01_p1 PARTITION OF t_partition_list_0039_01 FOR VALUES IN (10);
CREATE TABLE t_partition_list_0039_01_p2 PARTITION OF t_partition_list_0039_01 FOR VALUES IN (20);
CREATE TABLE t_partition_list_0039_01_p3 PARTITION OF t_partition_list_0039_01 FOR VALUES IN (30);
CREATE TABLE t_partition_list_0039_01_p4 PARTITION OF t_partition_list_0039_01 FOR VALUES IN (40);

-- Step2: 创建普通表, expect:成功
DROP TABLE IF EXISTS t_partition_list_0039_02;
CREATE TABLE t_partition_list_0039_02 (
    p_id INT
);

-- Step3: 创建触发器函数, expect:成功
CREATE OR REPLACE FUNCTION insert_func() RETURNS TRIGGER AS $$
BEGIN
    INSERT INTO t_partition_list_0039_02 VALUES (1);
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;
/

-- Step4: 创建 insert 触发器, expect:成功
CREATE TRIGGER insert_trigger
BEFORE INSERT ON t_partition_list_0039_01
FOR EACH ROW
EXECUTE FUNCTION insert_func();

-- Step5: 在 list 分区表中插入数据, expect:成功
INSERT INTO t_partition_list_0039_01 VALUES (10);

-- Step6: 查看触发器是否生效, expect:成功
SELECT * FROM t_partition_list_0039_01;
SELECT * FROM t_partition_list_0039_02;

-- Step7: 清理环境, expect:成功
DROP TABLE IF EXISTS t_partition_list_0039_01;
DROP TABLE IF EXISTS t_partition_list_0039_02;
DROP FUNCTION IF EXISTS insert_func();



