-- @owner chenyingrui
-- @testpoint: 插入非法空值,合理报错ERROR: invalid input syntax for type integer: " "

drop table if exists int08;
create table int08 (id int,name int);
insert into int08 values (1,' ');
drop table int08;