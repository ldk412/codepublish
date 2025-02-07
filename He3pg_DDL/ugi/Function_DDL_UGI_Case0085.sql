-- @owner: ruanxiaodong
-- @testpoint: 验证【范围】分区表【truncate partition】时，update global index关键字对【btree】类型【普通索引】的重建作用

-- 创建分区表，插入样例数据，建立索引
DROP TABLE IF EXISTS test_ugi_085;
CREATE TABLE test_ugi_085
(
    c_id integer NOT NULL,
    c_name varchar(16) DEFAULT 'omm',
    c_class varchar(20) NOT NULL
) PARTITION BY RANGE (c_id);

CREATE TABLE test_ugi_085_p1 PARTITION OF test_ugi_085 FOR VALUES FROM (MINVALUE) TO (1001);
CREATE TABLE test_ugi_085_p2 PARTITION OF test_ugi_085 FOR VALUES FROM (1001) TO (2001);
CREATE TABLE test_ugi_085_p3 PARTITION OF test_ugi_085 FOR VALUES FROM (2001) TO (3001);
CREATE TABLE test_ugi_085_p4 PARTITION OF test_ugi_085 FOR VALUES FROM (3001) TO (4001);
CREATE TABLE test_ugi_085_p5 PARTITION OF test_ugi_085 FOR VALUES FROM (4001) TO (5001);
CREATE TABLE test_ugi_085_p6 PARTITION OF test_ugi_085 FOR VALUES FROM (5001) TO (6001);

INSERT INTO test_ugi_085 (c_id, c_class) SELECT r, '1-1' FROM generate_series(1, 1000) AS r;
INSERT INTO test_ugi_085 (c_id, c_class) SELECT r, '1-2' FROM generate_series(1001, 2000) AS r;
INSERT INTO test_ugi_085 (c_id, c_class) SELECT r, '1-3' FROM generate_series(2001, 3000) AS r;
INSERT INTO test_ugi_085 (c_id, c_class) SELECT r, '1-4' FROM generate_series(3001, 4000) AS r;
INSERT INTO test_ugi_085 (c_id, c_class) SELECT r, '1-5' FROM generate_series(4001, 5000) AS r;
INSERT INTO test_ugi_085 (c_id, c_class) SELECT r, '1-6' FROM generate_series(5001, 6000) AS r;

CREATE INDEX global_index_id_085 ON test_ugi_085 (c_id);
CREATE INDEX global_index_class_085 ON test_ugi_085 (c_class);

-- 收集统计信息
ANALYZE test_ugi_085;

-- 确认清空分区可以破坏索引，并重建索引global_index_id_085
-- 表test_ugi_085中数据量为6000行
SELECT COUNT(*) FROM test_ugi_085;
-- 查看执行计划，确认走index scan
EXPLAIN ANALYZE SELECT * FROM test_ugi_085 WHERE c_id = 5333;
-- 清空分区p2，破坏索引
TRUNCATE TABLE test_ugi_085_p2;
-- 分区p2已被清空，表中数据为5000行
SELECT COUNT(*) FROM test_ugi_085;
-- 查看执行计划，可能仍走index scan，但数据已变化
EXPLAIN ANALYZE SELECT * FROM test_ugi_085 WHERE c_id = 5333;
-- 重建索引
REINDEX INDEX global_index_id_085;
-- 查看执行计划，确认走index scan
EXPLAIN ANALYZE SELECT * FROM test_ugi_085 WHERE c_id = 5333;
VACUUM ANALYZE;

-- 清空分区p3，破坏索引
TRUNCATE TABLE test_ugi_085_p3;
SELECT COUNT(*) FROM test_ugi_085;

-- 查看执行计划，c_id走index scan
EXPLAIN ANALYZE SELECT * FROM test_ugi_085 WHERE c_id = 5333;
EXPLAIN ANALYZE SELECT * FROM test_ugi_085 WHERE c_class = '5-2';

-- 执行insert、update、delete等操作
INSERT INTO test_ugi_085 (c_id, c_class) SELECT r, '1-1' FROM generate_series(1005, 1020) AS r;
UPDATE test_ugi_085 SET c_class = '2-1' WHERE c_id = 5005;
DELETE FROM test_ugi_085 WHERE c_id = 4830;
-- 查看执行计划，c_id走index scan
EXPLAIN ANALYZE SELECT * FROM test_ugi_085 WHERE c_id = 5333;

-- 确认test_ugi_085表中数据量正确，4015行
SELECT COUNT(*) FROM test_ugi_085;
-- 清理表
DROP TABLE test_ugi_085;