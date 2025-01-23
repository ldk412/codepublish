-- @owner: linruichao
-- @testpoint: SET TABLESPACE：未设置表空间，设置为新的表空间

DROP TABLE if EXISTS test_index_table_121 CASCADE;
create table test_index_table_121(
    c_int int,
    c_date date
) partition by range(c_date);
CREATE TABLE test_index_table_121_p1 PARTITION OF test_index_table_121 FOR VALUES FROM (MINVALUE) TO ('1990-01-01 00:00:00');

--建索引
drop index if exists index_121_01;
create index index_121_01 on test_index_table_121(c_date);
select relname from pg_class where relname like 'index_121_%' order by relname;

--清理环境
DROP TABLE if EXISTS test_index_table_121 CASCADE;
drop tablespace if exists test_space_121_01;
