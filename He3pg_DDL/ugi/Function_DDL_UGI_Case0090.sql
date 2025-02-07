-- @owner: ruanxiaodong
-- @testpoint: 验证【范围】分区表【truncate partition】时，update global index关键字对【btree】类型【多字段索引】的重建作用

-- 创建分区表，插入样例数据，建立索引
DROP TABLE IF EXISTS test_ugi_090;
CREATE TABLE test_ugi_090 (
    c_id integer NOT NULL,
    c_name varchar(16) DEFAULT 'omm',
    c_class varchar(20) NOT NULL
) PARTITION BY RANGE (c_id);

-- 创建分区
CREATE TABLE test_ugi_090_p1 PARTITION OF test_ugi_090 FOR VALUES FROM (MINVALUE) TO (1001);
CREATE TABLE test_ugi_090_p2 PARTITION OF test_ugi_090 FOR VALUES FROM (1001) TO (2001);
CREATE TABLE test_ugi_090_p3 PARTITION OF test_ugi_090 FOR VALUES FROM (2001) TO (3001);
CREATE TABLE test_ugi_090_p4 PARTITION OF test_ugi_090 FOR VALUES FROM (3001) TO (4001);
CREATE TABLE test_ugi_090_p5 PARTITION OF test_ugi_090 FOR VALUES FROM (4001) TO (5001);
CREATE TABLE test_ugi_090_p6 PARTITION OF test_ugi_090 FOR VALUES FROM (5001) TO (6001);

-- 插入数据
INSERT INTO test_ugi_090 (c_id, c_class) SELECT r, '1-1' FROM generate_series(1, 1000) AS r;
INSERT INTO test_ugi_090 (c_id, c_class) SELECT r, '1-2' FROM generate_series(1001, 2000) AS r;
INSERT INTO test_ugi_090 (c_id, c_class) SELECT r, '1-3' FROM generate_series(2001, 3000) AS r;
INSERT INTO test_ugi_090 (c_id, c_class) SELECT r, '1-4' FROM generate_series(3001, 4000) AS r;
INSERT INTO test_ugi_090 (c_id, c_class) SELECT r, '1-5' FROM generate_series(4001, 5000) AS r;
INSERT INTO test_ugi_090 (c_id, c_class) SELECT r, '1-6' FROM generate_series(5001, 6000) AS r;

-- 创建索引
CREATE INDEX global_index_id_090 ON test_ugi_090 (c_id, c_name);
CREATE INDEX global_index_class_090 ON test_ugi_090 (c_class, c_name);

-- 收集统计信息
ANALYZE test_ugi_090;

-- 确认清空分区可以破坏索引，并重建索引global_index_id_090
-- 表test_ugi_090中数据量为6000行
SELECT COUNT(*) FROM test_ugi_090;

-- 查看执行计划，确认走index scan
EXPLAIN ANALYZE SELECT * FROM test_ugi_090 WHERE c_id = 5333;

-- 清空分区p2，破坏索引
-- PostgreSQL不支持直接清空分区的操作，因此需要手动删除分区中的数据
TRUNCATE TABLE test_ugi_090_p2;

-- 分区p2已被清空，表中数据为5000行
SELECT COUNT(*) FROM test_ugi_090;


-- 查看执行计划，可能仍走index scan，但数据已变化
EXPLAIN ANALYZE SELECT * FROM test_ugi_090 WHERE c_id = 5333;

-- 重建索引
REINDEX INDEX global_index_id_090;


-- 查看执行计划，确认走index scan
EXPLAIN ANALYZE SELECT * FROM test_ugi_090 WHERE c_id = 5333;

-- 执行清理
VACUUM ANALYZE;

-- 清空分区p3，破坏索引，PostgreSQL不支持update global index关键字
-- 手动删除分区中的数据
TRUNCATE TABLE test_ugi_090_p3;

-- 查看表中数据量
SELECT COUNT(*) FROM test_ugi_090;


-- 查看执行计划，c_id走index scan
EXPLAIN ANALYZE SELECT * FROM test_ugi_090 WHERE c_id = 5333;
EXPLAIN ANALYZE SELECT * FROM test_ugi_090 WHERE c_class = '5-2';

-- 执行清理
VACUUM ANALYZE;

-- 执行insert、update、delete等操作
INSERT INTO test_ugi_090 (c_id, c_class) SELECT r, '1-1' FROM generate_series(1005, 1020) AS r;
UPDATE test_ugi_090 SET c_class = '2-1' WHERE c_id = 5005;
DELETE FROM test_ugi_090 WHERE c_id = 4830;

-- 查看执行计划，c_id走index scan
EXPLAIN ANALYZE SELECT * FROM test_ugi_090 WHERE c_id = 5333;

-- 确认test_ugi_090表中数据量正确，4015行
SELECT COUNT(*) FROM test_ugi_090;

-- 清理表
DROP TABLE test_ugi_090;