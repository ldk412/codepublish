-- @owner: ruanxiaodong
-- @testpoint: 验证【范围】分区表【exchange partition】时，update global index关键字对【btree】类型【唯一性多字段索引】的重建作用

-- 创建分区表，插入样例数据，建立索引
DROP TABLE IF EXISTS test_ugi_097;
CREATE TABLE test_ugi_097 (
    c_id integer NOT NULL,
    c_name varchar(16) DEFAULT 'omm',
    c_class varchar(20) NOT NULL
) PARTITION BY RANGE (c_id);

-- 创建分区
CREATE TABLE test_ugi_097_p1 PARTITION OF test_ugi_097 FOR VALUES FROM (MINVALUE) TO (1001);
CREATE TABLE test_ugi_097_p2 PARTITION OF test_ugi_097 FOR VALUES FROM (1001) TO (2001);
CREATE TABLE test_ugi_097_p3 PARTITION OF test_ugi_097 FOR VALUES FROM (2001) TO (3001);
CREATE TABLE test_ugi_097_p4 PARTITION OF test_ugi_097 FOR VALUES FROM (3001) TO (4001);
CREATE TABLE test_ugi_097_p5 PARTITION OF test_ugi_097 FOR VALUES FROM (4001) TO (5001);
CREATE TABLE test_ugi_097_p6 PARTITION OF test_ugi_097 FOR VALUES FROM (5001) TO (6001);

-- 插入数据
INSERT INTO test_ugi_097 (c_id, c_class) SELECT r, '1-1' FROM generate_series(1, 1000) AS r;
INSERT INTO test_ugi_097 (c_id, c_class) SELECT r, '1-2' FROM generate_series(1001, 2000) AS r;
INSERT INTO test_ugi_097 (c_id, c_class) SELECT r, '1-3' FROM generate_series(2001, 3000) AS r;
INSERT INTO test_ugi_097 (c_id, c_class) SELECT r, '1-4' FROM generate_series(3001, 4000) AS r;
INSERT INTO test_ugi_097 (c_id, c_class) SELECT r, '1-5' FROM generate_series(4001, 5000) AS r;
INSERT INTO test_ugi_097 (c_id, c_class) SELECT r, '1-6' FROM generate_series(5001, 6000) AS r;

-- 创建唯一索引
CREATE UNIQUE INDEX global_index_id_097 ON test_ugi_097 (c_id, c_name);

-- 创建用于交换的普通表
DROP TABLE IF EXISTS test_ugi_097_temp;
CREATE TABLE test_ugi_097_temp (
    c_id integer NOT NULL,
    c_name varchar(16) DEFAULT 'omm',
    c_class varchar(20) NOT NULL
);
INSERT INTO test_ugi_097_temp (c_id, c_class) SELECT r, '1-4' FROM generate_series(3001, 3500) AS r;

-- 收集统计信息
ANALYZE test_ugi_097;

-- 确认交换分区可以破坏索引，并重建索引global_index_id_097
-- 查看分区表（6000行）、普通表的数据量（500行）
SELECT COUNT(*) FROM test_ugi_097;
SELECT COUNT(*) FROM test_ugi_097_temp;

-- 查看执行计划，确认走index scan
EXPLAIN ANALYZE SELECT * FROM test_ugi_097 WHERE c_id = 2333;

-- 重建索引
REINDEX INDEX global_index_id_097;


-- 查看执行计划，确认走index scan
EXPLAIN ANALYZE SELECT * FROM test_ugi_097 WHERE c_id = 2333;

-- 执行清理
VACUUM ANALYZE;

-- 查看执行计划，c_id走index scan
EXPLAIN ANALYZE SELECT * FROM test_ugi_097 WHERE c_id = 2333;

-- 执行update、delete等操作
UPDATE test_ugi_097 SET c_class = '2-1' WHERE c_id = 5005;
DELETE FROM test_ugi_097 WHERE c_id = 4830;

-- 查看执行计划，c_id走index scan
EXPLAIN ANALYZE SELECT * FROM test_ugi_097 WHERE c_id = 2333;

-- 确认test_ugi_097表中数据量正确，5999行
SELECT COUNT(*) FROM test_ugi_097;

-- 清理表
DROP TABLE test_ugi_097;
DROP TABLE test_ugi_097_temp;
