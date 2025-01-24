-- @owner: linruichao
-- @testpoint: TABLESPACE index_partition_tablespace：指定分区是分区表空间

DROP TABLE if EXISTS test_index_table_107 CASCADE;
create table test_index_table_107(
    c_int int,
    c_date date
) partition by range(c_date);

--建索引
drop index if exists index_107_01;
create index index_107_01 on test_index_table_107(c_date);
select relname from pg_class where relname like 'index_107_%' order by relname;

--自动拓展分区表
DROP TABLE if EXISTS test_index_table_107 CASCADE;
create table test_index_table_107(
    c_int int,
    c_date date
) partition by range(c_date);
CREATE TABLE test_index_table_107_p1 PARTITION OF test_index_table_107 FOR VALUES FROM (MINVALUE) TO ('1990-01-01 00:00:00');

--建索索引
drop index if exists index_107_01;
create index index_107_01 on test_index_table_107(c_date);
select relname from pg_class where relname like 'index_107_%' order by relname;

--清理环境
DROP TABLE if EXISTS test_index_table_107 CASCADE;