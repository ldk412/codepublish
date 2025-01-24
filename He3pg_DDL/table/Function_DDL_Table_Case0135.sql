
-- @testpoint: 不支持创建列类型为二进制类型blob的表
-- @owner: jikang
drop table if exists table_2;
create table table_2(a BLOB);
drop table if exists table_2;
