-- @owner: linruichao
-- @testpoint: 改分区名称并通过索引查询

--建普通表
DROP TABLE if EXISTS test_index_table_176 CASCADE;
create table test_index_table_176(c_int int) partition by range(c_int);
CREATE TABLE test_index_table_176_p1 PARTITION OF test_index_table_176 FOR VALUES FROM (MINVALUE) TO (100);
CREATE TABLE test_index_table_176_p2 PARTITION OF test_index_table_176 FOR VALUES FROM (100) TO (1000);
CREATE TABLE test_index_table_176_p3 PARTITION OF test_index_table_176 FOR VALUES FROM (1000) TO (5000);
CREATE TABLE test_index_table_176_p4 PARTITION OF test_index_table_176 FOR VALUES FROM (5000) TO (10001);

drop index if exists index_176_01_p1;
drop index if exists index_176_01_p2;
drop index if exists index_176_01_p3;
drop index if exists index_176_01_p4;
CREATE INDEX index_176_01_p1 ON test_index_table_176_p1 (c_int);
CREATE INDEX index_176_01_p2 ON test_index_table_176_p2 (c_int);
CREATE INDEX index_176_01_p3 ON test_index_table_176_p3 (c_int);
CREATE INDEX index_176_01_p4 ON test_index_table_176_p4 (c_int);

select relname from pg_class where relname like 'index_176_%';

--重命名
explain select c_int from test_index_table_176 where c_int > 50 group by c_int;
ALTER TABLE test_index_table_176 DETACH PARTITION test_index_table_176_p1;
ALTER TABLE test_index_table_176_p1 RENAME TO test_index_table_176_p5;
ALTER TABLE test_index_table_176 ATTACH PARTITION test_index_table_176_p5 FOR VALUES FROM (MINVALUE) TO (100);

explain select c_int from test_index_table_176 where c_int > 50 group by c_int;

--清理环境
DROP TABLE if EXISTS test_index_table_176_01 CASCADE;
DROP TABLE if EXISTS test_index_table_176 CASCADE;

