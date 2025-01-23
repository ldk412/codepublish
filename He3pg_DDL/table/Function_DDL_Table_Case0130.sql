-- @owner: jikang
-- @testpoint: 不支持创建列类型为字符类型NVARCHAR2(n)的表
drop table if exists table_1;
create table table_1(a NVARCHAR2(10));
drop table if exists table_1;
