
-- @testpoint: 创建列类型是BINARY_INTEGER的表，超出边界时合理报错
-- @owner: jikang
drop table if exists table_1;
--ERROR
create table table_1(a BINARY_INTEGER);
drop table if exists table_1;
