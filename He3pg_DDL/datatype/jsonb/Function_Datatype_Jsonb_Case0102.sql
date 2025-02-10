
-- @testpoint: 创建数据类型为json的列存表：不支持，合理报错
-- @owner: yuchen

--列存表：不支持json类型
drop table if exists tab1081;
create table tab1081(id int,name varchar,message json);

drop table if exists tab1082;
--列存分区表表：不支持json类型，合理报错
create table tab1082(id int,name varchar,message json)
partition by range(message);

--清理数据
drop table if exists tab1081;
drop table if exists tab1082;
