-- @owner: guochongtao
-- @testpoint: 分区表创建本地和全局索引后，执行analyze

--step1:创建分区; expect:成功-- Step 1: 创建分区表; expect:成功
-- Step 1: 创建分区表
-- 创建分区表
DROP TABLE IF EXISTS t_partition_0079;

CREATE TABLE t_partition_0079 (
    inv_date_sk INTEGER NOT NULL,
    inv_item_sk DECIMAL NOT NULL,
    inv_warehouse_sk INTEGER NOT NULL,
    inv_quantity_on_hand INTEGER,
    PRIMARY KEY (inv_item_sk, inv_date_sk)
)
PARTITION BY RANGE (inv_date_sk);

-- 创建具体的分区
CREATE TABLE t_partition_0079_p1 PARTITION OF t_partition_0079
FOR VALUES FROM (MINVALUE) TO (10000);

CREATE TABLE t_partition_0079_p2 PARTITION OF t_partition_0079
FOR VALUES FROM (10000) TO (20000);

CREATE TABLE t_partition_0079_p3 PARTITION OF t_partition_0079
FOR VALUES FROM (20000) TO (30000);

CREATE TABLE t_partition_0079_p4 PARTITION OF t_partition_0079
FOR VALUES FROM (30000) TO (40000);

CREATE TABLE t_partition_0079_p5 PARTITION OF t_partition_0079
FOR VALUES FROM (40000) TO (50000);

CREATE TABLE t_partition_0079_p6 PARTITION OF t_partition_0079
FOR VALUES FROM (50000) TO (60000);

CREATE TABLE t_partition_0079_p7 PARTITION OF t_partition_0079
FOR VALUES FROM (60000) TO (MAXVALUE);

-- 创建索引
CREATE INDEX i_partition_0079_01 ON t_partition_0079 (inv_warehouse_sk, inv_date_sk);
CREATE INDEX i_partition_0079_02 ON t_partition_0079 (inv_date_sk, inv_quantity_on_hand);
CREATE INDEX i_partition_0079_03 ON t_partition_0079 (inv_warehouse_sk);

-- 执行 ANALYZE
ANALYZE t_partition_0079;

-- 清理环境
DROP TABLE t_partition_0079 CASCADE;

