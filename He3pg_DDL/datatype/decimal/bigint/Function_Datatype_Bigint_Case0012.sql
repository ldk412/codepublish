-- @owner chenyingrui
-- @testpoint: 插入bool类型 合理报错ERROR: column "name" is of type bigint but expression is of type boolean

drop table if exists bigint11;
create table bigint11 (name bigint);
insert into bigint11 values (true);
insert into bigint11 values (false);
drop table bigint11;