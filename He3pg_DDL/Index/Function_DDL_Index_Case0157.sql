-- @owner: linruichao
-- @testpoint: reindex：行存drop掉之后重新reindex：合理报错

--建普通表
DROP TABLE if EXISTS test_index_table_157 CASCADE;
create table test_index_table_157(c_int int) partition by range(c_int);
CREATE TABLE test_index_table_157_p1 PARTITION OF test_index_table_157 FOR VALUES FROM (MINVALUE) TO (100);
CREATE TABLE test_index_table_157_p2 PARTITION OF test_index_table_157 FOR VALUES FROM (100) TO (1000);
CREATE TABLE test_index_table_157_p3 PARTITION OF test_index_table_157 FOR VALUES FROM (1000) TO (5000);
CREATE TABLE test_index_table_157_p4 PARTITION OF test_index_table_157 FOR VALUES FROM (5000) TO (10001);


--建索引
drop index if exists index_157_01_p1;
drop index if exists index_157_01_p2;
drop index if exists index_157_01_p3;
drop index if exists index_157_01_p3;
CREATE INDEX index_157_01_p1 ON test_index_table_157_p1 (c_int);
CREATE INDEX index_157_01_p2 ON test_index_table_157_p2 (c_int);
CREATE INDEX index_157_01_p3 ON test_index_table_157_p3 (c_int);
CREATE INDEX index_157_01_p4 ON test_index_table_157_p4 (c_int);
select relname from pg_class where relname like 'index_157_%' order by relname;

--清理环境
DROP TABLE if EXISTS test_index_table_157 CASCADE;