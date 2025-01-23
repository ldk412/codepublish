-- @owner: linruichao
-- @testpoint:SET TABLESPACE：未设置或已设置表空间，设置为不存在的表空间

DROP TABLE if EXISTS test_index_table_122 CASCADE;
create table test_index_table_122(
    c_int int,
    c_date date
) partition by range(c_date);
CREATE TABLE test_index_table_122_p1 PARTITION OF test_index_table_122 FOR VALUES FROM (MINVALUE) TO ('1990-01-01 00:00:00');

--建索引
drop index if exists index_122_01;
drop index if exists index_122_02;
create index index_122_02 on test_index_table_122(c_date);
select relname from pg_class where relname like 'index_122_%' order by relname;

--rename
select spcname from PG_TABLESPACE where oid in (select reltablespace from pg_class where relname like '%index_122%');

--清理环境
DROP TABLE if EXISTS test_index_table_122 CASCADE;
drop tablespace if exists test_space_122_01;
drop tablespace if exists test_space_122_02;