-- @owner: linruichao
-- @testpoint: SET TABLESPACE：已设置表空间，设置为原有空间:success

DROP TABLE if EXISTS test_index_table_120 CASCADE;
create table test_index_table_120(
    c_int int,
    c_date date
) partition by range(c_date);
CREATE TABLE test_index_table_120_p1 PARTITION OF test_index_table_120 FOR VALUES FROM (MINVALUE) TO ('1990-01-01 00:00:00');


--建索引
drop index if exists index_120_01;
create index index_120_01 on test_index_table_120(c_date) ;
select relname from pg_class where relname like 'index_120_%' order by relname;

--select tablespace from pg_indexes where indexname = 'index_120_01';
select spcname from PG_TABLESPACE where oid = (select reltablespace from pg_class where relname ='index_120_01');

--清理环境
DROP TABLE if EXISTS test_index_table_120 CASCADE;
drop tablespace if exists test_space_120_01;
