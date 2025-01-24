
-- @testpoint: 创建列类型是tinyint表，超出边界时合理报错
-- @owner: jikang
drop table if exists table_1;
--ERROR:  tinyint
create table table_1(a TINYINT);
drop table if exists table_1;
