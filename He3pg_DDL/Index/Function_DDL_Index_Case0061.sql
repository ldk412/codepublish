-- @owner: linruichao
-- @testpoint: column_name：列存分区表常用数据类型1列：successs

DROP TABLE if EXISTS test_index_table_061_01 CASCADE;
DROP TABLE if EXISTS test_index_table_061_02 CASCADE;
DROP TABLE if EXISTS test_index_table_061_03 CASCADE;
DROP TABLE if EXISTS test_index_table_061_04 CASCADE;
DROP TABLE if EXISTS test_index_table_061_05 CASCADE;
DROP TABLE if EXISTS test_index_table_061_06 CASCADE;
DROP TABLE if EXISTS test_index_table_061_07 CASCADE;
DROP TABLE if EXISTS test_index_table_061_08 CASCADE;
DROP TABLE if EXISTS test_index_table_061_09 CASCADE;
DROP TABLE if EXISTS test_index_table_061_10 CASCADE;

create table test_index_table_061_01(c_int INTEGER) PARTITION BY RANGE(c_int);
CREATE TABLE test_index_table_061_01_p1 PARTITION OF test_index_table_061_01 FOR VALUES FROM (MINVALUE) TO (100);

create table test_index_table_061_02(c_numeric NUMERIC)  PARTITION BY RANGE(c_numeric);
CREATE TABLE test_index_table_061_02_p1 PARTITION OF test_index_table_061_02 FOR VALUES FROM (MINVALUE) TO (100);

create table test_index_table_061_03(c_float FLOAT) PARTITION BY RANGE(c_float);
CREATE TABLE test_index_table_061_03_p1 PARTITION OF test_index_table_061_03 FOR VALUES FROM (MINVALUE) TO (100);

create table test_index_table_061_06(c_char CHAR) PARTITION BY RANGE(c_char);
CREATE TABLE test_index_table_061_06_p1 PARTITION OF test_index_table_061_06 FOR VALUES FROM (MINVALUE) TO (1);

create table test_index_table_061_07(c_varchar VARCHAR) PARTITION BY RANGE(c_varchar);
CREATE TABLE test_index_table_061_07_p1 PARTITION OF test_index_table_061_07 FOR VALUES FROM (MINVALUE) TO (100);

create table test_index_table_061_08(c_clob TEXT) PARTITION BY RANGE(c_clob);
CREATE TABLE test_index_table_061_08_p1 PARTITION OF test_index_table_061_08 FOR VALUES FROM (MINVALUE) TO ('g');
CREATE TABLE test_index_table_061_08_p2 PARTITION OF test_index_table_061_08 FOR VALUES FROM ('g') TO ('z');

create table test_index_table_061_09(c_text TEXT) PARTITION BY RANGE(c_text);
CREATE TABLE test_index_table_061_09_p1 PARTITION OF test_index_table_061_09 FOR VALUES FROM (MINVALUE) TO ('g');
CREATE TABLE test_index_table_061_09_p2 PARTITION OF test_index_table_061_09 FOR VALUES FROM ('g') TO ('z');

create table test_index_table_061_10(c_date DATE) PARTITION BY RANGE(c_date);
CREATE TABLE test_index_table_061_10_p1 PARTITION OF test_index_table_061_10 FOR VALUES FROM (MINVALUE) TO ('1900-01-01 00:00:00');

--建psort索引
drop index if exists index_061_01;
drop index if exists index_061_02;
drop index if exists index_061_03;
drop index if exists index_061_04;
drop index if exists index_061_05;
drop index if exists index_061_06;
drop index if exists index_061_07;
drop index if exists index_061_08;
drop index if exists index_061_09;
drop index if exists index_061_10;

create index index_061_01 on test_index_table_061_01(c_int);
create index index_061_02 on test_index_table_061_02(c_numeric);
create index index_061_03 on test_index_table_061_03(c_float);
create index index_061_06 on test_index_table_061_06(c_char);
create index index_061_07 on test_index_table_061_07(c_varchar);
create index index_061_08 on test_index_table_061_08(c_clob);
create index index_061_09 on test_index_table_061_09(c_text);
create index index_061_10 on test_index_table_061_10(c_date);

select relname from pg_class where relname like 'index_061_%' order by relname;

--btree
drop index if exists index_061_01;
drop index if exists index_061_02;
drop index if exists index_061_03;
drop index if exists index_061_04;
drop index if exists index_061_05;
drop index if exists index_061_06;
drop index if exists index_061_07;
drop index if exists index_061_08;
drop index if exists index_061_09;
drop index if exists index_061_10;

create index index_061_01 on test_index_table_061_01 using btree(c_int);
create index index_061_02 on test_index_table_061_02 using btree(c_numeric);
create index index_061_03 on test_index_table_061_03 using btree(c_float);
create index index_061_06 on test_index_table_061_06 using btree(c_char);
create index index_061_07 on test_index_table_061_07 using btree(c_varchar);
create index index_061_08 on test_index_table_061_08 using btree(c_clob);
create index index_061_09 on test_index_table_061_09 using btree(c_text);
create index index_061_10 on test_index_table_061_10 using btree(c_date);

select relname from pg_class where relname like 'index_061_%' order by relname;

--gin
drop index if exists index_061_01;
drop index if exists index_061_02;
drop index if exists index_061_03;
drop index if exists index_061_04;
drop index if exists index_061_05;
drop index if exists index_061_06;
drop index if exists index_061_07;
drop index if exists index_061_08;
drop index if exists index_061_09;
drop index if exists index_061_10;

create index index_061_01 on test_index_table_061_01 using gin(to_tsvector('english', c_int));
create index index_061_02 on test_index_table_061_02 using gin(to_tsvector('english', c_numeric));
create index index_061_03 on test_index_table_061_03 using gin(to_tsvector('english', c_float));
create index index_061_06 on test_index_table_061_06 using gin(to_tsvector('english', c_char));
create index index_061_07 on test_index_table_061_07 using gin(to_tsvector('english', c_varchar));
create index index_061_08 on test_index_table_061_08 using gin(to_tsvector('english', c_clob));
create index index_061_09 on test_index_table_061_09 using gin(to_tsvector('english', c_text));
create index index_061_10 on test_index_table_061_10 using gin(to_tsvector('english', c_date));
select relname from pg_class where relname like 'index_061_%' order by relname;

--清理环境
drop index if exists index_061_01;
drop index if exists index_061_02;
drop index if exists index_061_03;
drop index if exists index_061_04;
drop index if exists index_061_05;
drop index if exists index_061_06;
drop index if exists index_061_07;
drop index if exists index_061_08;
drop index if exists index_061_09;
drop index if exists index_061_10;
DROP TABLE if EXISTS test_index_table_061_01 CASCADE;
DROP TABLE if EXISTS test_index_table_061_02 CASCADE;
DROP TABLE if EXISTS test_index_table_061_03 CASCADE;
DROP TABLE if EXISTS test_index_table_061_04 CASCADE;
DROP TABLE if EXISTS test_index_table_061_05 CASCADE;
DROP TABLE if EXISTS test_index_table_061_06 CASCADE;
DROP TABLE if EXISTS test_index_table_061_07 CASCADE;
DROP TABLE if EXISTS test_index_table_061_08 CASCADE;
DROP TABLE if EXISTS test_index_table_061_09 CASCADE;
DROP TABLE if EXISTS test_index_table_061_10 CASCADE;
