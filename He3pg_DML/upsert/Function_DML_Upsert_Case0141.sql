-- @owner: huangwei
-- @testpoint: hash分区表基于分区唯一索引进行upsert数据

--step01:创建表 expect:成功
DROP TABLE IF EXISTS t_dml_upsert_0141;
CREATE TABLE t_dml_upsert_0141 (
                                   col1 INT,
                                   col2 INT
) PARTITION BY HASH (col1);

-- 创建分区
CREATE TABLE t_dml_upsert_0141_p1 PARTITION OF t_dml_upsert_0141 FOR VALUES WITH (MODULUS 2, REMAINDER 0);
CREATE TABLE t_dml_upsert_0141_p2 PARTITION OF t_dml_upsert_0141 FOR VALUES WITH (MODULUS 2, REMAINDER 1);

-- step02: 在 col1 列创建唯一索引 expect:成功
CREATE UNIQUE INDEX t_unique_key ON t_dml_upsert_0141 (col1);

-- step03: upsert 数据, 查询表 expect:成功
-- 注意：PostgreSQL 不支持 `ON CONFLICT (product_no)`，因为 `product_no` 并不是表中的字段。
-- 使用 `ON CONFLICT (col1)` 来指定冲突的字段。
-- PostgreSQL 不支持 `DO UPDATE SET NOTHING`，应使用 `DO NOTHING`。
INSERT INTO t_dml_upsert_0141 VALUES (2, 2)
    ON CONFLICT (col1) DO NOTHING;

-- 查询表数据
SELECT * FROM t_dml_upsert_0141;

-- step04: 清理环境 expect:成功
DROP TABLE t_dml_upsert_0141 CASCADE;
