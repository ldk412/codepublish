
-- @testpoint: 不支持创建列类型为二进制类型raw的表
-- @owner: jikang
drop table if exists table_2;
create table table_2(a RAW);
drop table if exists table_2;
