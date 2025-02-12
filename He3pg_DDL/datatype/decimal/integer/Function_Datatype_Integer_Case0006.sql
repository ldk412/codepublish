-- @owner chenyingrui
-- @testpoint: 插入bool类型 合理报错ERROR: column "name" is of type integer but expression is of type boolean

drop table if exists integer06;
create table integer06 (name integer);
insert into integer06 values (false);
insert into integer06 values (true);
select * from integer06;
drop table integer06;