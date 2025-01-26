-- @owner:ruanxiaodong

-- @testpoint: 验证【范围】分区表【exchange partition】时，update global index关键字对【btree】类型【多字段索引】的重建作用，合理报错

--创建分区表，插入样例数据，建立全局索引
-- 删除表（如果存在）
DROP TABLE IF EXISTS test_ugi_007;

-- 创建主表（分区表）
CREATE TABLE test_ugi_007
(
    c_id integer NOT NULL,
    c_name varchar(16) DEFAULT 'omm',
    c_class varchar(20) NOT NULL
) PARTITION BY LIST (c_id);

-- 创建分区
CREATE TABLE test_ugi_007_p1 PARTITION OF test_ugi_007 FOR VALUES IN (1, 2, 3);
CREATE TABLE test_ugi_007_p2 PARTITION OF test_ugi_007 FOR VALUES IN (4, 5, 6);
CREATE TABLE test_ugi_007_p3 PARTITION OF test_ugi_007 FOR VALUES IN (7, 8, 9);
CREATE TABLE test_ugi_007_p4 PARTITION OF test_ugi_007 FOR VALUES IN (10, 11, 12);
CREATE TABLE test_ugi_007_p5 PARTITION OF test_ugi_007 FOR VALUES IN (13, 14, 15);
CREATE TABLE test_ugi_007_p6 PARTITION OF test_ugi_007 FOR VALUES IN (16, 17, 18);

-- 插入数据
INSERT INTO test_ugi_007 (c_id, c_class) SELECT r, '1-1' FROM generate_series(1, 3) AS r;
INSERT INTO test_ugi_007 (c_id, c_class) SELECT r, '1-2' FROM generate_series(4, 6) AS r;
INSERT INTO test_ugi_007 (c_id, c_class) SELECT r, '1-3' FROM generate_series(7, 9) AS r;
INSERT INTO test_ugi_007 (c_id, c_class) SELECT r, '1-4' FROM generate_series(10, 12) AS r;
INSERT INTO test_ugi_007 (c_id, c_class) SELECT r, '1-5' FROM generate_series(13, 15) AS r;
INSERT INTO test_ugi_007 (c_id, c_class) SELECT r, '1-6' FROM generate_series(16, 18) AS r;

-- 创建索引（在主表上创建索引，适用于所有分区）
CREATE INDEX global_index_id_007 ON test_ugi_007 (c_id, c_name);
CREATE INDEX global_index_class_007 ON test_ugi_007 (c_class, c_name);

--创建exchange用的普通表
drop table if exists test_ugi_007_temp;
create table test_ugi_007_temp
(
    c_id integer not null,
    c_name varchar(16) default 'omm',
    c_class varchar(20) not null
);
insert into test_ugi_007_temp(c_id, c_class) select r, '1-4' from generate_series(10,12) as r;

--收集统计信息
analyse test_ugi_007;

--确认交换分区可以破坏全局索引，并使用alter index xxx rebuild重建索引global_index_id_007
--查看分区表（18行）、普通表的数据量（3行）
select count(*) from test_ugi_007;
select count(*) from test_ugi_007_temp;
--查看执行计划，确认走index scan
explain analyse select * from test_ugi_007 where c_id = 10;
--交换分区p4，破坏全局索引，不支持exchange, 合理报错
ALTER TABLE test_ugi_007 EXCHANGE PARTITION test_ugi_007_p4 WITH TABLE test_ugi_007_temp;
--清理表
drop table test_ugi_007;
drop table test_ugi_007_temp;

