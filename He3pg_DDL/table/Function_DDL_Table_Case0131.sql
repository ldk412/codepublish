
-- @testpoint: 不支持创建列类型为字符类型clob的表
-- @owner: jikang
drop table if exists table_2;
create table table_2(a CLOB);
drop table if exists table_2;
