-- @owner chenyingrui
-- @testpoint: 插入负整数

drop table if exists float8_15;
create table float8_15 (name float8);
insert into float8_15 values (-12122);
insert into float8_15 values (-9999^2);
select * from float8_15;
drop table float8_15;
