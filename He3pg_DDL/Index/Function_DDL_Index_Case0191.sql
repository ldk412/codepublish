-- @owner: linruichao
-- @testpoint: create index CONCURRENTLY：指定多个索引名:合理报错

--建普通表
DROP TABLE if EXISTS test_index_table_191 CASCADE;
create table test_index_table_191(c_int int);

--建索引
drop index if exists index_191_01;
drop index if exists index_191_02;
CREATE INDEX CONCURRENTLY index_191_01 ON test_index_table_191 (c_int);
CREATE INDEX CONCURRENTLY index_191_02 ON test_index_table_191 (c_int);

--清理环境
DROP TABLE if EXISTS test_index_table_191 CASCADE;