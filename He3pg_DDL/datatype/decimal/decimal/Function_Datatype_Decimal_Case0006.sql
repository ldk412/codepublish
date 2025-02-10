-- @owner chenyingrui
-- @testpoint: 插入bool类型 合理报错ERROR: column "name" is of type numeric but expression is of type boolean

drop table if exists decimal_06;
create table decimal_06 (name decimal);
insert into decimal_06 values (true);
insert into decimal_06 values (false);
select * from decimal_06;
drop table decimal_06;

