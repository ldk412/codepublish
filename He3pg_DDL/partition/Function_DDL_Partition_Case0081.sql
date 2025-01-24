-- @owner: guochongtao
-- @testpoint: 分区表split和merge之后,分区reloptions信息继承原分区

--step01:创建分区表 expect:成功
DROP TABLE IF EXISTS t_ddl_partiton_0081;

CREATE TABLE t_ddl_partiton_0081 (
    INV_DATE_SK INTEGER NOT NULL,
    INV_ITEM_SK INTEGER NOT NULL,
    INV_WAREHOUSE_SK INTEGER NOT NULL,
    INV_QUANTITY_ON_HAND INTEGER
)
PARTITION BY RANGE (INV_DATE_SK);

-- 创建具体的分区
CREATE TABLE t_ddl_partiton_0081_p0 PARTITION OF t_ddl_partiton_0081
FOR VALUES FROM (MINVALUE) TO (5000);

CREATE TABLE t_ddl_partiton_0081_p1 PARTITION OF t_ddl_partiton_0081
FOR VALUES FROM (5000) TO (10000);

CREATE TABLE t_ddl_partiton_0081_p2 PARTITION OF t_ddl_partiton_0081
FOR VALUES FROM (10000) TO (20000);

CREATE TABLE t_ddl_partiton_0081_p3 PARTITION OF t_ddl_partiton_0081
FOR VALUES FROM (20000) TO (30000);

CREATE TABLE t_ddl_partiton_0081_p4 PARTITION OF t_ddl_partiton_0081
FOR VALUES FROM (30000) TO (40000);

CREATE TABLE t_ddl_partiton_0081_p5 PARTITION OF t_ddl_partiton_0081
FOR VALUES FROM (40000) TO (50000);

CREATE TABLE t_ddl_partiton_0081_p6 PARTITION OF t_ddl_partiton_0081
FOR VALUES FROM (50000) TO (60000);

CREATE TABLE t_ddl_partiton_0081_p7 PARTITION OF t_ddl_partiton_0081
FOR VALUES FROM (60000) TO (100001);

-- Step 02: 查询分区的 reloptions; expect:成功
SELECT relname, reloptions
FROM pg_class
WHERE relname LIKE 't_ddl_partiton_0081_p%'
ORDER BY relname;

-- Step 03: 执行 split 操作; expect:成功
-- 注意：PostgreSQL 不支持直接的 SPLIT PARTITION 操作，需要手动拆分
ALTER TABLE t_ddl_partiton_0081 DETACH PARTITION t_ddl_partiton_0081_p0;

CREATE TABLE t_ddl_partiton_0081_p10 PARTITION OF t_ddl_partiton_0081
FOR VALUES FROM (MINVALUE) TO (2500);

CREATE TABLE t_ddl_partiton_0081_p11 PARTITION OF t_ddl_partiton_0081
FOR VALUES FROM (2500) TO (5000);

-- 将原分区 p0 的数据手动分配到新分区 p10 和 p11
INSERT INTO t_ddl_partiton_0081_p10
SELECT * FROM t_ddl_partiton_0081_p0
WHERE INV_DATE_SK < 2500;

INSERT INTO t_ddl_partiton_0081_p11
SELECT * FROM t_ddl_partiton_0081_p0
WHERE INV_DATE_SK >= 2500;

DROP TABLE t_ddl_partiton_0081_p0;

-- Step 04: 查询分区的 reloptions; expect:新分区继承 reloptions 信息
SELECT relname, reloptions
FROM pg_class
WHERE relname LIKE 't_ddl_partiton_0081_p%'
ORDER BY relname;

-- Step 05: 执行 merge 操作; expect:成功
-- 注意：PostgreSQL 不支持直接的 MERGE PARTITION 操作，需要手动合并
ALTER TABLE t_ddl_partiton_0081 DETACH PARTITION t_ddl_partiton_0081_p10;
ALTER TABLE t_ddl_partiton_0081 DETACH PARTITION t_ddl_partiton_0081_p11;

CREATE TABLE t_ddl_partiton_0081_p8 PARTITION OF t_ddl_partiton_0081
FOR VALUES FROM (MINVALUE) TO (5000);

-- 将原分区 p10 和 p11 的数据手动合并到新分区 p8
INSERT INTO t_ddl_partiton_0081_p8
SELECT * FROM t_ddl_partiton_0081_p10
UNION ALL
SELECT * FROM t_ddl_partiton_0081_p11;

DROP TABLE t_ddl_partiton_0081_p10;
DROP TABLE t_ddl_partiton_0081_p11;

-- Step 06: 查询分区的 reloptions; expect:新分区继承 reloptions 信息
SELECT relname, reloptions
FROM pg_class
WHERE relname LIKE 't_ddl_partiton_0081_p%'
ORDER BY relname;

-- Step 07: 清理环境; expect:成功
DROP TABLE t_ddl_partiton_0081 CASCADE;
