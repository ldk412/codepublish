-- @owner: linruichao
-- @testpoint: TABLESPACE：不存在的表空间

DROP TABLE if EXISTS test_index_table_098 CASCADE;
create table test_index_table_098(c_float1 float);

--建索引
drop index if exists index_098_01;

--不存在的表空间
create index index_098_01 on test_index_table_098 using btree(c_float1)  where c_float1 >50;

--清理环境
DROP TABLE if EXISTS test_index_table_098 CASCADE;
