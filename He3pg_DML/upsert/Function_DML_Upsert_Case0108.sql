--@owner:huangwei
-- @testpoint: 创建列存表指定唯一约束

drop table if exists mykey_0a;
create table mykey_0a
(
   name char(20) ,
   id int unique ,
   address char(50)
);

drop table mykey_0a cascade;
