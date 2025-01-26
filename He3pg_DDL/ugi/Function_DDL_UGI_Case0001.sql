-- @owner:ruanxiaodong

-- @testpoint: 验证【列表】分区表【drop partition】时，update global index关键字对【btree】类型【普通索引】的重建作用

--创建分区表，插入样例数据，建立索引
-- 删除表（如果存在）
DROP TABLE IF EXISTS test_ugi_001;

-- 创建主表（分区表）
CREATE TABLE test_ugi_001
(
    c_id integer NOT NULL,
    c_name varchar(16) DEFAULT 'omm',
    c_class varchar(20) NOT NULL
) PARTITION BY LIST (c_id);

-- 创建分区
CREATE TABLE test_ugi_001_p1 PARTITION OF test_ugi_001 FOR VALUES IN (1, 2, 3);
CREATE TABLE test_ugi_001_p2 PARTITION OF test_ugi_001 FOR VALUES IN (4, 5, 6);
CREATE TABLE test_ugi_001_p3 PARTITION OF test_ugi_001 FOR VALUES IN (7, 8, 9);
CREATE TABLE test_ugi_001_p4 PARTITION OF test_ugi_001 FOR VALUES IN (10, 11, 12);
CREATE TABLE test_ugi_001_p5 PARTITION OF test_ugi_001 FOR VALUES IN (13, 14, 15);
CREATE TABLE test_ugi_001_p6 PARTITION OF test_ugi_001 FOR VALUES IN (16, 17, 18);

-- 插入数据
INSERT INTO test_ugi_001 (c_id, c_class) SELECT r, '1-1' FROM generate_series(1, 3) AS r;
INSERT INTO test_ugi_001 (c_id, c_class) SELECT r, '1-2' FROM generate_series(4, 6) AS r;
INSERT INTO test_ugi_001 (c_id, c_class) SELECT r, '1-3' FROM generate_series(7, 9) AS r;
INSERT INTO test_ugi_001 (c_id, c_class) SELECT r, '1-4' FROM generate_series(10, 12) AS r;
INSERT INTO test_ugi_001 (c_id, c_class) SELECT r, '1-5' FROM generate_series(13, 15) AS r;
INSERT INTO test_ugi_001 (c_id, c_class) SELECT r, '1-6' FROM generate_series(16, 18) AS r;

-- 创建索引
CREATE INDEX idx_test_ugi_001_c_id ON test_ugi_001 (c_id);
CREATE INDEX idx_test_ugi_001_c_class ON test_ugi_001 (c_class);

--收集统计信息
analyse test_ugi_001;

--禁用seqscan
set enable_seqscan = off;

--查看执行计划，确认走index scan
explain analyse select * from test_ugi_001 where c_id = 10;
-- 将分区 p2 从父表中分离
ALTER TABLE test_ugi_001 DETACH PARTITION test_ugi_001_p2;
-- 删除分区表
DROP TABLE test_ugi_001_p2;
--查看执行计划，走seq scan
explain analyse select * from test_ugi_001 where c_id = 10;

-- 将分区 p2 从父表中分离
ALTER TABLE test_ugi_001 DETACH PARTITION test_ugi_001_p3;
-- 删除分区表
DROP TABLE test_ugi_001_p3;
--查看执行计划，c_id走index scan，c_class走seq scan
explain analyse select * from test_ugi_001 where c_id = 10;
explain analyse select * from test_ugi_001 where c_class = '1-2';

--执行insert、update、delete等操作
insert into test_ugi_001(c_id, c_class) select r, '1-1' from generate_series(1,3) as r;
update test_ugi_001 set c_class = '2-1' where c_id = 10;
delete from test_ugi_001 where c_id = 10;
--查看执行计划，c_id走index scan
explain analyse select * from test_ugi_001 where c_id = 10;

--确认test_ugi_001表中数据量正确，14行
select count(*) from test_ugi_001;
--清理表
drop table test_ugi_001;