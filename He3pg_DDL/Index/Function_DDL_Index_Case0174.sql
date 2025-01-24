-- @owner: linruichao
-- @testpoint:分区表local索引，增加和删除分区，增加索引

--建普通分区表
DROP TABLE if EXISTS test_index_table_174 CASCADE;
create table test_index_table_174(c_int int) partition by range(c_int);
CREATE TABLE test_index_table_174_p1 PARTITION OF test_index_table_174 FOR VALUES FROM (MINVALUE) TO (100);
CREATE TABLE test_index_table_174_p2 PARTITION OF test_index_table_174 FOR VALUES FROM (100) TO (1000);
CREATE TABLE test_index_table_174_p3 PARTITION OF test_index_table_174 FOR VALUES FROM (1000) TO (5000);
CREATE TABLE test_index_table_174_p4 PARTITION OF test_index_table_174 FOR VALUES FROM (5000) TO (10001);

--创建索引
drop index if exists index_174_01_p1;
drop index if exists index_174_01_p2;
drop index if exists index_174_01_p3;
drop index if exists index_174_01_p4;
CREATE INDEX index_174_01_p1 ON test_index_table_174_p1 (c_int);
CREATE INDEX index_174_01_p2 ON test_index_table_174_p2 (c_int);
CREATE INDEX index_174_01_p3 ON test_index_table_174_p3 (c_int);
CREATE INDEX index_174_01_p4 ON test_index_table_174_p4 (c_int);

SELECT child.relname AS partition_name FROM pg_inherits JOIN pg_class parent ON pg_inherits.inhparent = parent.oid JOIN pg_class child ON pg_inherits.inhrelid = child.oid WHERE parent.relname = 'test_index_table_174';

--增加分区
explain select c_int from test_index_table_174 where c_int > 5000 group by c_int;
CREATE TABLE p5 PARTITION OF test_index_table_174 FOR VALUES FROM (10001) TO (50000);
explain select c_int from test_index_table_174 where c_int > 20000 group by c_int;
SELECT child.relname AS partition_name FROM pg_inherits JOIN pg_class parent ON pg_inherits.inhparent = parent.oid JOIN pg_class child ON pg_inherits.inhrelid = child.oid WHERE parent.relname = 'test_index_table_174';

--删除分区
explain select c_int from test_index_table_174 where c_int < 50 group by c_int;
ALTER TABLE test_index_table_174 DETACH PARTITION test_index_table_174_p1;
DROP TABLE test_index_table_174_p1;
explain select c_int from test_index_table_174 where c_int < 50 group by c_int;

--清理环境
DROP TABLE if EXISTS test_index_table_174 CASCADE;