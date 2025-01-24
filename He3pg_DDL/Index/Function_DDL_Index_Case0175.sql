-- @owner: linruichao
-- @testpoint:对表重命名查看索引

--建普通表
DROP TABLE if EXISTS test_index_table_175 CASCADE;
create table test_index_table_175(c_int int) partition by range(c_int);
CREATE TABLE test_index_table_175_p1 PARTITION OF test_index_table_175 FOR VALUES FROM (MINVALUE) TO (100);
CREATE TABLE test_index_table_175_p2 PARTITION OF test_index_table_175 FOR VALUES FROM (100) TO (1000);
CREATE TABLE test_index_table_175_p3 PARTITION OF test_index_table_175 FOR VALUES FROM (1000) TO (5000);
CREATE TABLE test_index_table_175_p4 PARTITION OF test_index_table_175 FOR VALUES FROM (5000) TO (10001);

drop index if exists index_table_175_p1;
drop index if exists index_table_175_p2;
drop index if exists index_table_175_p3;
drop index if exists tindex_table_175_p4;
CREATE INDEX index_175_01_p1 ON test_index_table_175_p1 (c_int);
CREATE INDEX index_175_01_p2 ON test_index_table_175_p2 (c_int);
CREATE INDEX index_175_01_p3 ON test_index_table_175_p3 (c_int);
CREATE INDEX index_175_01_p4 ON test_index_table_175_p4 (c_int);

select relname from pg_class where relname like 'index_175_%';
explain select c_int from test_index_table_175 where c_int > 5000 group by c_int;

--重命名
alter table test_index_table_175  rename to test_index_table_175_01;
explain select c_int from test_index_table_175_01 where c_int > 5000 group by c_int;

--清理环境
DROP TABLE if EXISTS test_index_table_175_01 CASCADE;