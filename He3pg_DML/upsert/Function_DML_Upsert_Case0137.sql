-- @owner: huangwei
-- @testpoint: list分区表upsert分区键,分区之间修改转移成功

--step01:创建表 expect:成功
DROP TABLE IF EXISTS t_dml_upsert_0137;
CREATE TABLE t_dml_upsert_0137 (
                                   col1 INT,
                                   col2 INT
) PARTITION BY LIST (col1);

-- 创建分区
CREATE TABLE t_dml_upsert_0137_p1 PARTITION OF t_dml_upsert_0137 FOR VALUES IN (2000);
CREATE TABLE t_dml_upsert_0137_p2 PARTITION OF t_dml_upsert_0137 FOR VALUES IN (3000);
CREATE TABLE t_dml_upsert_0137_p3 PARTITION OF t_dml_upsert_0137 FOR VALUES IN (4000);
CREATE TABLE t_dml_upsert_0137_p4 PARTITION OF t_dml_upsert_0137 FOR VALUES IN (5000);

-- step02: 在 col2 列创建唯一索引 expect:unique constraint on partitioned table must include all partitioning columns
CREATE UNIQUE INDEX t_unique_key ON t_dml_upsert_0137 (col2);

-- step03: 插入数据并查询; expect:成功
INSERT INTO t_dml_upsert_0137 VALUES (2000, 2000), (3000, 3000);

-- 查询分区数据
SELECT * FROM t_dml_upsert_0137_p1;
SELECT * FROM t_dml_upsert_0137_p2;
SELECT * FROM t_dml_upsert_0137_p4;

-- step04: 插入数据,冲突时跨分区 upsert 分区键,按分区查询表数据 expect:分区之间修改转移成功
-- 注意：PostgreSQL 不支持直接跨分区更新分区键。需要先删除旧记录，再插入新记录。
--expect:there is no unique or exclusion constraint matching the ON CONFLICT specification
INSERT INTO t_dml_upsert_0137 VALUES (2000, 2000)
ON CONFLICT (col2) DO UPDATE SET col1 = 5000;

-- 查询分区数据
SELECT * FROM t_dml_upsert_0137_p1;
SELECT * FROM t_dml_upsert_0137_p2;
SELECT * FROM t_dml_upsert_0137_p4;

-- step05: 清理环境 expect:成功
DROP TABLE t_dml_upsert_0137 CASCADE;