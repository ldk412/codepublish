-- @owner:ruanxiaodong

-- @testpoint: 验证【列表】分区表【truncate partition】时，update global index关键字对【btree】类型【唯一性多字段索引】的重建作用，合理报错

-- 删除表（如果存在）
DROP TABLE IF EXISTS test_ugi_020;

-- 创建主表（分区表）
CREATE TABLE test_ugi_020
(
    c_id integer NOT NULL,
    c_name varchar(16) DEFAULT 'omm',
    c_class varchar(20) NOT NULL
) PARTITION BY LIST (c_id);

-- 创建分区
CREATE TABLE test_ugi_020_p1 PARTITION OF test_ugi_020 FOR VALUES IN (1, 2, 3);
CREATE TABLE test_ugi_020_p2 PARTITION OF test_ugi_020 FOR VALUES IN (4, 5, 6);
CREATE TABLE test_ugi_020_p3 PARTITION OF test_ugi_020 FOR VALUES IN (7, 8, 9);
CREATE TABLE test_ugi_020_p4 PARTITION OF test_ugi_020 FOR VALUES IN (10, 11, 12);
CREATE TABLE test_ugi_020_p5 PARTITION OF test_ugi_020 FOR VALUES IN (13, 14, 15);
CREATE TABLE test_ugi_020_p6 PARTITION OF test_ugi_020 FOR VALUES IN (16, 17, 18);

-- 插入数据
INSERT INTO test_ugi_020 (c_id, c_class) SELECT r, '1-1' FROM generate_series(1, 3) AS r;
INSERT INTO test_ugi_020 (c_id, c_class) SELECT r, '1-2' FROM generate_series(4, 6) AS r;
INSERT INTO test_ugi_020 (c_id, c_class) SELECT r, '1-3' FROM generate_series(7, 9) AS r;
INSERT INTO test_ugi_020 (c_id, c_class) SELECT r, '1-4' FROM generate_series(10, 12) AS r;
INSERT INTO test_ugi_020 (c_id, c_class) SELECT r, '1-5' FROM generate_series(13, 15) AS r;
INSERT INTO test_ugi_020 (c_id, c_class) SELECT r, '1-6' FROM generate_series(16, 18) AS r;

-- 创建唯一索引
CREATE UNIQUE INDEX global_index_id_020 ON test_ugi_020 (c_id, c_name);

-- 创建交换用的普通表
DROP TABLE IF EXISTS test_ugi_020_temp;
CREATE TABLE test_ugi_020_temp
(
    c_id integer NOT NULL,
    c_name varchar(16) DEFAULT 'omm',
    c_class varchar(20) NOT NULL
);
INSERT INTO test_ugi_020_temp (c_id, c_class) SELECT r, '1-4' FROM generate_series(10, 12) AS r;

-- 收集统计信息
ANALYSE test_ugi_020;

-- 查看分区表和普通表的数据量
SELECT count(*) FROM test_ugi_020;
SELECT count(*) FROM test_ugi_020_temp;

-- 查看执行计划，确认走 index scan
EXPLAIN ANALYSE SELECT * FROM test_ugi_020 WHERE c_id = 2;

-- 清空分区 p2
TRUNCATE TABLE test_ugi_020_p2;

-- 查看索引状态
SELECT c.relname AS index_name, i.indisusable AS is_usable
FROM pg_index i
JOIN pg_class c ON i.indexrelid = c.oid
WHERE i.indrelid = 'test_ugi_020'::regclass;

-- 如果索引不可用，重建索引
REINDEX INDEX global_index_id_020;

-- 清理表
DROP TABLE test_ugi_020;
DROP TABLE test_ugi_020_temp;