-- @owner: opentestcase005
-- @date: 2020/8/20
-- @testpoint: 创建列存表指定主键约束
-- @modified by: opentestcase001 at 2021/7/15,增加清理环境

drop table if exists mykey_0a;
create table mykey_0a
(
   name char(20) ,
   id int primary key ,
   address char(50)
) with (ORIENTATION = COLUMN) ;

drop table mykey_0a cascade;