-- @owner: guochongtao
-- @testpoint: List分区表与普通表交换数据（对应信息严格一致）

--step1:创建list分区表;expect:成功
DROP TABLE IF EXISTS t_partition_list_0061;

CREATE TABLE t_partition_list_0061 (
    id   INT,
    name VARCHAR(100),
    age  INT
) PARTITION BY LIST (id);

CREATE TABLE t_partition_list_0061_p1 PARTITION OF t_partition_list_0061
    FOR VALUES IN (10);

CREATE TABLE t_partition_list_0061_p2 PARTITION OF t_partition_list_0061
    FOR VALUES IN (20);

-- Step 2: 插入数据
INSERT INTO t_partition_list_0061 VALUES (10, '张三', 25);
INSERT INTO t_partition_list_0061 VALUES (10, '张三', 26);
INSERT INTO t_partition_list_0061 VALUES (20, '张三', 27);
INSERT INTO t_partition_list_0061 VALUES (20, '张三', 28);

-- Step 3: 创建普通表
DROP TABLE IF EXISTS exchange_tab;

CREATE TABLE exchange_tab (
    id   INT,
    name VARCHAR(100),
    age  INT
);

-- Step 4: 插入数据
INSERT INTO exchange_tab VALUES (10, '里斯', 25);
INSERT INTO exchange_tab VALUES (10, '里斯', 26);

-- Step 5: 交换数据
ALTER TABLE t_partition_list_0061
    DETACH PARTITION t_partition_list_0061_p1;

ALTER TABLE t_partition_list_0061
    ATTACH PARTITION t_partition_list_0061_p1
    FOR VALUES IN (10);

ALTER TABLE exchange_tab
    RENAME TO t_partition_list_0061_p1_temp;

ALTER TABLE t_partition_list_0061_p1
    RENAME TO exchange_tab;

ALTER TABLE t_partition_list_0061_p1_temp
    RENAME TO t_partition_list_0061_p1;

-- Step 6: 查看数据
SELECT * FROM exchange_tab;
SELECT * FROM t_partition_list_0061 ORDER BY id ASC;

-- Step 7: 清理环境
DROP TABLE IF EXISTS t_partition_list_0061;
DROP TABLE IF EXISTS exchange_tab;