-- @owner: linruichao
-- @testpoint: 不存在的分区表空间

DROP TABLE if EXISTS test_index_table_111 CASCADE;
create table test_index_table_111(
    c_int int,
    c_date date
) partition by range(c_date);
CREATE TABLE test_index_table_111_p1 PARTITION OF test_index_table_111 FOR VALUES FROM (MINVALUE) TO ('1990-01-01 00:00:00');


--建索引：合理报错
drop index if exists index_111_01;
create index index_111_01 on test_index_table_111(c_date);
select relname from pg_class where relname like 'index_111_%' order by relname;

--清理数据
DROP TABLE if EXISTS test_index_table_111 CASCADE;
