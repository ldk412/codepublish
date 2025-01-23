-- @owner: linruichao
-- @testpoint: 唯一索引：唯一约束+唯一索引：success
--建表
DROP TABLE if EXISTS test_index_table_051_01 CASCADE;
DROP TABLE if EXISTS test_index_table_051_02 CASCADE;
DROP TABLE if EXISTS test_index_table_051_03 CASCADE;
create table test_index_table_051_01(id int unique);
create table test_index_table_051_02(id int unique) PARTITION BY RANGE(id);
CREATE TABLE test_index_table_051_p1 PARTITION OF test_index_table_051_02 FOR VALUES FROM (MINVALUE) TO (100);
CREATE TABLE test_index_table_051_p2 PARTITION OF test_index_table_051_02 FOR VALUES FROM (100) TO (1000);
CREATE TABLE test_index_table_051_p3 PARTITION OF test_index_table_051_02 FOR VALUES FROM (1000) TO (MAXVALUE);
create  TEMPORARY table test_index_table_051_03(id int unique);

--建索引
DROP INDEX IF EXISTS index_051_01;
DROP INDEX IF EXISTS index_051_02;
DROP INDEX IF EXISTS index_051_03;
create unique index index_051_01 on test_index_table_051_01(id);
create unique index index_051_02 on test_index_table_051_02(id);
create unique index index_051_03 on test_index_table_051_03(id);

--查询索引
select relname from pg_class where relname='index_051_01';
select relname from pg_class where relname='index_051_02';
select relname from pg_class where relname='index_051_03';

--清理数据
DROP TABLE if EXISTS test_index_table_051_01 CASCADE;
DROP TABLE if EXISTS test_index_table_051_02 CASCADE;
DROP TABLE if EXISTS test_index_table_051_03 CASCADE;