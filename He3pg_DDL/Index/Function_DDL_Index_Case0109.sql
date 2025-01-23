-- @owner: linruichao
-- @testpoint:PARTITION:index_partition_name普通分区表

--分区表
DROP TABLE if EXISTS test_index_table_109 CASCADE;
create table test_index_table_109(
    c_int int,
    c_date date
) partition by range(c_date);

--建索引
drop index if exists index_109_01;
create index index_109_01 on test_index_table_109(c_date);
select relname from pg_class where relname like 'index_109_%' order by relname;

--清理环境
DROP TABLE if EXISTS test_index_table_109 CASCADE;
