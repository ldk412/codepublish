-- @owner: linruichao
-- @testpoint:reset：FILLFACTOR:0-100

--建表
DROP TABLE if EXISTS test_index_table_128 CASCADE;
create table test_index_table_128(
    c_int int,
    c_date date
) partition by range(c_date);
CREATE TABLE test_index_table_128_p1 PARTITION OF test_index_table_128 FOR VALUES FROM (MINVALUE) TO ('1990-01-01 00:00:00');


--建索引
drop index if exists index_128_01;
create index index_128_01 on test_index_table_128(c_date) with (fillfactor=50);
select relname from pg_class where relname like 'index_128_%' order by relname;

--清理环境
DROP TABLE if EXISTS test_index_table_128 CASCADE;