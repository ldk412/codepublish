-- @owner: linruichao
-- @testpoint: 唯一索引：行存表主键约束+唯一索引：success

--建表
DROP TABLE if EXISTS test_index_table_053_01 CASCADE;
DROP TABLE if EXISTS test_index_table_053_02 CASCADE;
DROP TABLE if EXISTS test_index_table_053_03 CASCADE;
create table test_index_table_053_01(id int PRIMARY KEY);
create table test_index_table_053_02(id int PRIMARY KEY) PARTITION BY RANGE(id);
CREATE TABLE test_index_table_053_p1 PARTITION OF test_index_table_053_02 FOR VALUES FROM (MINVALUE) TO (100);
CREATE TABLE test_index_table_053_p2 PARTITION OF test_index_table_053_02 FOR VALUES FROM (100) TO (1000);
CREATE TABLE test_index_table_053_p3 PARTITION OF test_index_table_053_02 FOR VALUES FROM (1000) TO (MAXVALUE);
create  TEMPORARY table test_index_table_053_03(id int PRIMARY KEY);

--建索引
DROP INDEX IF EXISTS index_053_01;
DROP INDEX IF EXISTS index_053_02;
DROP INDEX IF EXISTS index_053_03;
create unique index index_053_01 on test_index_table_053_01(id);
create unique index index_053_02 on test_index_table_053_02(id);
create unique index index_053_03 on test_index_table_053_03(id);

--查询索引
select relname from pg_class where relname='index_053_01';
select relname from pg_class where relname='index_053_02';
select relname from pg_class where relname='index_053_03';
explain select * from test_index_table_053_01 where id=1;
explain select * from test_index_table_053_02 where id=1;
explain select * from test_index_table_053_03 where id=1;

--清理数据
DROP TABLE if EXISTS test_index_table_053_01 CASCADE;
DROP TABLE if EXISTS test_index_table_053_02 CASCADE;
DROP TABLE if EXISTS test_index_table_053_03 CASCADE;