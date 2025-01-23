-- @owner: linruichao
-- @testpoint:PARTITION:index_partition_name自动拓展分区表

--分区表
DROP TABLE if EXISTS test_index_table_110 CASCADE;
create table test_index_table_110(
    c_int int,
    c_date date
) partition by range(c_date);


--建索引
drop index if exists index_110_01;
create index index_110_01 on test_index_table_110(c_date);
select relname from pg_class where relname like 'index_110_%' order by relname;

--清理环境
DROP TABLE if EXISTS test_index_table_110 CASCADE;
