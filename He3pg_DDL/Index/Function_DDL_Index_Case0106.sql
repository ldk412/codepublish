-- @owner: linruichao
-- @testpoint: PARTITION
--行存
DROP TABLE if EXISTS test_index_table_106 CASCADE;
create table test_index_table_106(
    c_int int,
    c_date date
) partition by range(c_date);
CREATE TABLE test_index_table_106_p1 PARTITION OF test_index_table_106 FOR VALUES FROM (MINVALUE) TO ('1990-01-01 00:00:00');

--建索引
drop index if exists index_106_01;
create index index_106_01 on test_index_table_106(c_date);
select relname from pg_class where relname like 'index_106_%' order by relname;