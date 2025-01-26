-- @owner:ruanxiaodong

-- @testpoint: 验证【哈希】分区表【truncate partition】时，update global index关键字对【btree】类型【普通索引】的重建作用，合理报错

-- 删除表（如果存在）
DROP TABLE IF EXISTS test_ugi_025;

-- 创建主表（分区表）
CREATE TABLE test_ugi_025
(
    c_id integer NOT NULL,
    c_name varchar(16) DEFAULT 'omm',
    c_class varchar(20) NOT NULL
) PARTITION BY HASH (c_id);

-- 创建分区
CREATE TABLE test_ugi_025_p1 PARTITION OF test_ugi_025 FOR VALUES WITH (MODULUS 6, REMAINDER 0);
CREATE TABLE test_ugi_025_p2 PARTITION OF test_ugi_025 FOR VALUES WITH (MODULUS 6, REMAINDER 1);
CREATE TABLE test_ugi_025_p3 PARTITION OF test_ugi_025 FOR VALUES WITH (MODULUS 6, REMAINDER 2);
CREATE TABLE test_ugi_025_p4 PARTITION OF test_ugi_025 FOR VALUES WITH (MODULUS 6, REMAINDER 3);
CREATE TABLE test_ugi_025_p5 PARTITION OF test_ugi_025 FOR VALUES WITH (MODULUS 6, REMAINDER 4);
CREATE TABLE test_ugi_025_p6 PARTITION OF test_ugi_025 FOR VALUES WITH (MODULUS 6, REMAINDER 5);

-- 插入数据
INSERT INTO test_ugi_025 (c_id, c_class) SELECT r, '1-1' FROM generate_series(1, 1000) AS r;
INSERT INTO test_ugi_025 (c_id, c_class) SELECT r, '1-2' FROM generate_series(1001, 2000) AS r;
INSERT INTO test_ugi_025 (c_id, c_class) SELECT r, '1-3' FROM generate_series(2001, 3000) AS r;
INSERT INTO test_ugi_025 (c_id, c_class) SELECT r, '1-4' FROM generate_series(3001, 4000) AS r;
INSERT INTO test_ugi_025 (c_id, c_class) SELECT r, '1-5' FROM generate_series(4001, 5000) AS r;
INSERT INTO test_ugi_025 (c_id, c_class) SELECT r, '1-6' FROM generate_series(5001, 6000) AS r;

-- 创建索引
CREATE INDEX global_index_id_025 ON test_ugi_025 (c_id);
CREATE INDEX global_index_class_025 ON test_ugi_025 (c_class);

-- 收集统计信息
ANALYSE test_ugi_025;

-- 查看表的数据量
SELECT count(*) FROM test_ugi_025;

-- 查看执行计划，确认走 index scan
EXPLAIN ANALYSE SELECT * FROM test_ugi_025 WHERE c_id = 5333;
--清空分区p2，破坏全局索引
ALTER TABLE test_ugi_025 DETACH PARTITION test_ugi_025_p2;
TRUNCATE TABLE test_ugi_025_p2;
ALTER TABLE test_ugi_025 ATTACH PARTITION test_ugi_025_p2 FOR VALUES WITH (MODULUS 6, REMAINDER 1);

--清理表
drop table test_ugi_025;