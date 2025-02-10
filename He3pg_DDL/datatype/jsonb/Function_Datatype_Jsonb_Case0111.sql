
-- @testpoint: 创建数据类型为jsonb的列存表：不支持，合理报错
-- @owner: yuchen

--列存表：不支持jsonb类型
drop table if exists tab1171;
create table tab1171(id int,name varchar,message jsonb) with(orientation=column);

--列存分区表表：不支持jsonb类型
drop table if exists tab1172;
create table tab1172(id int,name varchar,message jsonb)with(orientation=column)
partition by range(message);
 
--清理数据
drop table if exists tab1171;
drop table if exists tab1172;
