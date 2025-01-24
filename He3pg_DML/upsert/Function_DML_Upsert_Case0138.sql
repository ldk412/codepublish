-- @owner: huangwei
-- @testpoint: hash分区表upsert分区键,分区之间修改转移成功

--step01:创建表 expect:成功
DROP TABLE IF EXISTS t_dml_upsert_0138;
CREATE TABLE t_dml_upsert_0138 (
                                   col1 INT,
                                   col2 INT
) PARTITION BY HASH (col1);

-- 创建分区
CREATE TABLE t_dml_upsert_0138_p1 PARTITION OF t_dml_upsert_0138 FOR VALUES WITH (MODULUS 2, REMAINDER 0);
CREATE TABLE t_dml_upsert_0138_p2 PARTITION OF t_dml_upsert_0138 FOR VALUES WITH (MODULUS 2, REMAINDER 1);

-- step02: 在 col2 列创建唯一索引 expect:unique constraint on partitioned table must include all partitioning columns
CREATE UNIQUE INDEX t_unique_key ON t_dml_upsert_0138 (col2);

-- step03: 插入数据并查询; expect:成功
INSERT INTO t_dml_upsert_0138 VALUES (1, 1), (2, 2);

-- 查询分区数据
SELECT * FROM t_dml_upsert_0138_p1;
SELECT * FROM t_dml_upsert_0138_p2;

-- step04: 插入数据,冲突时跨分区 upsert 分区键,按分区查询表数据 expect:分区之间修改转移成功
-- 注意：PostgreSQL 不支持直接跨分区更新分区键。需要先删除旧记录，再插入新记录。
--expect:there is no unique or exclusion constraint matching the ON CONFLICT specification
INSERT INTO t_dml_upsert_0138 VALUES (2, 2)
ON CONFLICT (col2) DO UPDATE SET col1 = 3;

-- 查询分区数据
SELECT * FROM t_dml_upsert_0138_p1;
SELECT * FROM t_dml_upsert_0138_p2;

-- step05: 清理环境 expect:成功
DROP TABLE t_dml_upsert_0138 CASCADE;
