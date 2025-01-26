-- @owner:ruanxiaodong

-- @testpoint: 验证【间隔】分区表【truncate partition】时，update global index关键字对【btree】类型【多字段索引】的重建作用


-- 删除表（如果存在）
DROP TABLE IF EXISTS test_ugi_050;

-- 创建主表（分区表）
CREATE TABLE test_ugi_050
(
    c_id integer NOT NULL,
    c_date DATE,
    c_info varchar(20) NOT NULL
) PARTITION BY RANGE (c_date);

-- 创建分区
CREATE TABLE test_ugi_050_p1 PARTITION OF test_ugi_050 FOR VALUES FROM (MINVALUE) TO ('2021-06-01');
CREATE TABLE test_ugi_050_p2 PARTITION OF test_ugi_050 FOR VALUES FROM ('2021-06-01') TO ('2021-06-03');
CREATE TABLE test_ugi_050_p3 PARTITION OF test_ugi_050 FOR VALUES FROM ('2021-06-03') TO ('2021-06-05');
CREATE TABLE test_ugi_050_p4 PARTITION OF test_ugi_050 FOR VALUES FROM ('2021-06-05') TO ('2021-06-07');
CREATE TABLE test_ugi_050_p5 PARTITION OF test_ugi_050 FOR VALUES FROM ('2021-06-07') TO ('2021-06-09');

-- 插入数据
INSERT INTO test_ugi_050 (c_id, c_date, c_info) VALUES (1, '2021-05-30', '1-1');
INSERT INTO test_ugi_050 (c_id, c_date, c_info) VALUES (2, '2021-05-31', '1-1');
INSERT INTO test_ugi_050 (c_id, c_date, c_info) VALUES (3, '2021-06-01', '1-1');
INSERT INTO test_ugi_050 (c_id, c_date, c_info) VALUES (4, '2021-06-02', '1-2');
INSERT INTO test_ugi_050 (c_id, c_date, c_info) VALUES (5, '2021-06-03', '1-2');
INSERT INTO test_ugi_050 (c_id, c_date, c_info) VALUES (6, '2021-06-04', '1-3');
INSERT INTO test_ugi_050 (c_id, c_date, c_info) VALUES (7, '2021-06-05', '1-3');
INSERT INTO test_ugi_050 (c_id, c_date, c_info) VALUES (8, '2021-06-06', '1-4');
INSERT INTO test_ugi_050 (c_id, c_date, c_info) VALUES (9, '2021-06-07', '1-4');
INSERT INTO test_ugi_050 (c_id, c_date, c_info) VALUES (10, '2021-06-08', '1-5');

-- 创建索引
CREATE INDEX global_index_id_050 ON test_ugi_050 (c_id, c_date);
CREATE INDEX global_index_info_050 ON test_ugi_050 (c_id, c_info);

-- 收集统计信息
ANALYSE test_ugi_050;

-- 禁用 seq scan
SET enable_seqscan = off;

-- 查看执行计划，确认走 index scan
EXPLAIN ANALYSE SELECT * FROM test_ugi_050 WHERE c_date = '2021-06-01';

-- 清空分区 p2
TRUNCATE TABLE test_ugi_050_p2;

-- 查看执行计划，确认走 seq scan
EXPLAIN ANALYSE SELECT * FROM test_ugi_050 WHERE c_date = '2021-06-01';

-- 重建索引
REINDEX INDEX global_index_id_050;

-- 清空分区 p3
TRUNCATE TABLE test_ugi_050_p3;

-- 查看执行计划，确认 c_date 走 index scan，c_info 走 seq scan
EXPLAIN ANALYSE SELECT * FROM test_ugi_050 WHERE c_date = '2021-06-06';
EXPLAIN ANALYSE SELECT * FROM test_ugi_050 WHERE c_info = '1-4';

-- 执行清理
VACUUM ANALYSE test_ugi_050;


-- 清理表
DROP TABLE test_ugi_050;

-- 启用 seq_scan
SET enable_seqscan = on;