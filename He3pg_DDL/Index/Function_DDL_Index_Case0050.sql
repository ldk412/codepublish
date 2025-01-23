-- @owner: linruichao
-- @testpoint: 唯一索引：合理报错 列存表psort+gin+btree不支持：普通表，分区表，临时表

--建表
DROP TABLE if EXISTS test_index_table_050_01 CASCADE;
DROP TABLE if EXISTS test_index_table_050_02 CASCADE;
DROP TABLE if EXISTS test_index_table_050_03 CASCADE;
create table test_index_table_050_01(id int);
create table test_index_table_050_02(id int) PARTITION BY RANGE(id);
CREATE TABLE test_index_table_050_p1 PARTITION OF test_index_table_050_02 FOR VALUES FROM (MINVALUE) TO (100);
CREATE TABLE test_index_table_050_p2 PARTITION OF test_index_table_050_02 FOR VALUES FROM (100) TO (1000);
CREATE TABLE test_index_table_050_p3 PARTITION OF test_index_table_050_02 FOR VALUES FROM (1000) TO (MAXVALUE);
create  TEMPORARY table test_index_table_050_03(id int);

--建索引--临时表
DROP INDEX IF EXISTS index_050_01;
DROP INDEX IF EXISTS index_050_02;
DROP INDEX IF EXISTS index_050_03;
create unique index index_050_01 on test_index_table_050_03(id);
create unique index index_050_02 on test_index_table_050_03 USING gin(to_tsvector('english', id));
create unique index index_050_03 on test_index_table_050_03 USING btree(id) ;

--建索引--普通表
DROP INDEX IF EXISTS index_050_01;
DROP INDEX IF EXISTS index_050_02;
DROP INDEX IF EXISTS index_050_03;

create unique index index_050_01 on test_index_table_050_01(id);
create unique index index_050_02 on test_index_table_050_01 USING gin(to_tsvector('english', id));
create unique index index_050_03 on test_index_table_050_01 USING btree(id);

--建索引--分区表
DROP INDEX IF EXISTS index_050_01;
DROP INDEX IF EXISTS index_050_02;
DROP INDEX IF EXISTS index_050_03;
create unique index index_050_01 on test_index_table_050_02(id);
create unique index index_050_02 on test_index_table_050_02 USING gin(to_tsvector('english', id));
create unique index index_050_03 on test_index_table_050_02 USING btree(id);


--清理数据
DROP INDEX IF EXISTS index_050_01;
DROP INDEX IF EXISTS index_050_02;
DROP INDEX IF EXISTS index_050_03;
DROP TABLE if EXISTS test_index_table_050_01 CASCADE;
DROP TABLE if EXISTS test_index_table_050_02 CASCADE;
DROP TABLE if EXISTS test_index_table_050_03 CASCADE;