-- @owner: ruanxiaodong
-- @testpoint: 验证【范围】分区表【drop partition】时，update global index关键字对【btree】类型【普通索引】的重建作用

--创建分区表，插入样例数据，建立全局索引
-- 创建表
DROP TABLE IF EXISTS test_ugi_081;
CREATE TABLE test_ugi_081
(
    c_id integer NOT NULL,
    c_name varchar(16) DEFAULT 'omm',
    c_class varchar(20) NOT NULL
) PARTITION BY RANGE (c_id);

-- 创建分区
CREATE TABLE test_ugi_081_p1 PARTITION OF test_ugi_081 FOR VALUES FROM (MINVALUE) TO (1001);
CREATE TABLE test_ugi_081_p2 PARTITION OF test_ugi_081 FOR VALUES FROM (1001) TO (2001);
CREATE TABLE test_ugi_081_p3 PARTITION OF test_ugi_081 FOR VALUES FROM (2001) TO (3001);
CREATE TABLE test_ugi_081_p4 PARTITION OF test_ugi_081 FOR VALUES FROM (3001) TO (4001);
CREATE TABLE test_ugi_081_p5 PARTITION OF test_ugi_081 FOR VALUES FROM (4001) TO (5001);
CREATE TABLE test_ugi_081_p6 PARTITION OF test_ugi_081 FOR VALUES FROM (5001) TO (6001);

-- 插入数据
INSERT INTO test_ugi_081 (c_id, c_class) SELECT r, '1-1' FROM generate_series(1, 1000) AS r;
INSERT INTO test_ugi_081 (c_id, c_class) SELECT r, '1-2' FROM generate_series(1001, 2000) AS r;
INSERT INTO test_ugi_081 (c_id, c_class) SELECT r, '1-3' FROM generate_series(2001, 3000) AS r;
INSERT INTO test_ugi_081 (c_id, c_class) SELECT r, '1-4' FROM generate_series(3001, 4000) AS r;
INSERT INTO test_ugi_081 (c_id, c_class) SELECT r, '1-5' FROM generate_series(4001, 5000) AS r;
INSERT INTO test_ugi_081 (c_id, c_class) SELECT r, '1-6' FROM generate_series(5001, 6000) AS r;

-- 创建索引
CREATE INDEX global_index_id_081 ON test_ugi_081 (c_id);
CREATE INDEX global_index_class_081 ON test_ugi_081 (c_class);

-- 收集统计信息
ANALYZE test_ugi_081;

-- 查看执行计划，确认走index scan
EXPLAIN ANALYZE SELECT * FROM test_ugi_081 WHERE c_id = 2333;

-- 删除分区p2，破坏索引
ALTER TABLE test_ugi_081 DETACH PARTITION test_ugi_081_p2;


-- 查看执行计划，走seq scan
EXPLAIN ANALYZE SELECT * FROM test_ugi_081 WHERE c_id = 2333;

-- 重建索引
REINDEX INDEX global_index_id_081;

-- 查看执行计划，确认走index scan
EXPLAIN ANALYZE SELECT * FROM test_ugi_081 WHERE c_id = 2333;

-- 执行清理
VACUUM ANALYZE;


-- 查看执行计划，确认走index scan
EXPLAIN ANALYZE SELECT * FROM test_ugi_081 WHERE c_id = 2333;

-- 确认表中数据量正确
SELECT COUNT(*) FROM test_ugi_081;

-- 清理表
DROP TABLE test_ugi_081;