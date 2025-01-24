
-- @testpoint: 创建类型是大对象的列存表，不支持blob，合理报错
-- @owner: jikang
drop table if exists table_1;
create table table_1(a clob );
drop table if exists table_1;

drop table if exists table_2;
create table table_2(a blob );
drop table if exists table_2;
