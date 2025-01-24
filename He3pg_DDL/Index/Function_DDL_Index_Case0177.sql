-- @owner: linruichao
-- @testpoint:并分区查看索引

--建普通表
DROP TABLE if EXISTS test_index_table_177 CASCADE;
create table test_index_table_177(c_int int) partition by range(c_int);
CREATE TABLE test_index_table_177_p1 PARTITION OF test_index_table_177 FOR VALUES FROM (MINVALUE) TO (100);
CREATE TABLE test_index_table_177_p2 PARTITION OF test_index_table_177 FOR VALUES FROM (100) TO (1000);
CREATE TABLE test_index_table_177_p3 PARTITION OF test_index_table_177 FOR VALUES FROM (1000) TO (5000);
CREATE TABLE test_index_table_177_p4 PARTITION OF test_index_table_177 FOR VALUES FROM (5000) TO (10001);

drop index if exists index_177_01_p1;
drop index if exists index_177_01_p2;
drop index if exists index_177_01_p3;
drop index if exists index_177_01_p14;
CREATE INDEX index_177_01_p1 ON test_index_table_177_p1 (c_int);
CREATE INDEX index_177_01_p2 ON test_index_table_177_p2 (c_int);
CREATE INDEX index_177_01_p3 ON test_index_table_177_p3 (c_int);
CREATE INDEX index_177_01_p4 ON test_index_table_177_p4 (c_int);


--清理环境
DROP TABLE if EXISTS test_index_table_177 CASCADE;
