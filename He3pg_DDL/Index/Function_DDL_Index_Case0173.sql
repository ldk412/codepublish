-- @owner: linruichao
-- @testpoint: 分区表global索引，增加和删除分区，查看索引

--建普通表
DROP TABLE if EXISTS test_index_table_173 CASCADE;
create table test_index_table_173(c_int int) partition by range(c_int);
CREATE TABLE test_index_table_173_p1 PARTITION OF test_index_table_173 FOR VALUES FROM (MINVALUE) TO (100);
CREATE TABLE test_index_table_173_p2 PARTITION OF test_index_table_173 FOR VALUES FROM (100) TO (1000);
CREATE TABLE test_index_table_173_p3 PARTITION OF test_index_table_173 FOR VALUES FROM (1000) TO (5000);
CREATE TABLE test_index_table_173_p4 PARTITION OF test_index_table_173 FOR VALUES FROM (5000) TO (10001);

drop index if exists index_173_01;
create index index_173_01 on test_index_table_173(c_int);
select relname from pg_class where relname like 'index_173_%';

--增加分区
explain select c_int from test_index_table_173 where c_int > 5000 group by c_int;
CREATE TABLE p5 PARTITION OF test_index_table_173 FOR VALUES FROM (10001) TO (50000);
explain select c_int from test_index_table_173 where c_int > 5000 group by c_int;
explain select c_int from test_index_table_173 where c_int > 20000 group by c_int;

--删除分区
explain select c_int from test_index_table_173 where c_int < 50 group by c_int;
ALTER TABLE test_index_table_173 DETACH PARTITION test_index_table_173_p1;
DROP TABLE test_index_table_173_p1;
explain select c_int from test_index_table_173 where c_int < 50 group by c_int;

--清理环境
DROP TABLE if EXISTS test_index_table_173 CASCADE;