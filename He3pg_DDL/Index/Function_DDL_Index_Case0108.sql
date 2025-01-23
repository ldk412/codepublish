-- @owner: linruichao
-- @testpoint: 指定分区非分区表空间

DROP TABLE if EXISTS test_index_table_108 CASCADE;
create table test_index_table_108(
    c_int int,
    c_date date
) partition by range(c_date);

--建索引
drop index if exists index_108_01;
create index index_108_01 on test_index_table_108(c_date);
select relname from pg_class where relname like 'index_108_%' order by relname;

DROP TABLE if EXISTS test_index_table_108 CASCADE;