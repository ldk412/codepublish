-- @owner: linruichao
-- @testpoint: DROP INDEX CONCURRENTLY 在事务内执行：报错

--建普通表
DROP TABLE if EXISTS test_index_table_151 CASCADE;
create table test_index_table_151(c_int int) partition by range(c_int);
CREATE TABLE test_index_table_151_p1 PARTITION OF test_index_table_151 FOR VALUES FROM (MINVALUE) TO (100);
CREATE TABLE test_index_table_151_p2 PARTITION OF test_index_table_151 FOR VALUES FROM (100) TO (1000);
CREATE TABLE test_index_table_151_p3 PARTITION OF test_index_table_151 FOR VALUES FROM (1000) TO (5000);
CREATE TABLE test_index_table_151_p4 PARTITION OF test_index_table_151 FOR VALUES FROM (5000) TO (10001);

--建索引
drop index if exists index_151_01_p1;
drop index if exists index_151_01_p2;
drop index if exists index_151_01_p3;
drop index if exists index_151_01_p4;
CREATE INDEX index_151_01_p1 ON test_index_table_151_p1 (c_int);
CREATE INDEX index_151_01_p2 ON test_index_table_151_p2 (c_int);
CREATE INDEX index_151_01_p3 ON test_index_table_151_p3 (c_int);
CREATE INDEX index_151_01_p4 ON test_index_table_151_p4 (c_int);
select relname from pg_class where relname like 'index_151_%' order by relname;
DROP TABLE if EXISTS test_index_table_151 CASCADE;