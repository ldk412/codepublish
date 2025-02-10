-- @owner chenyingrui
-- @testpoint: 不指定精度，插入负整数

drop table if exists float15;
create table float15 (name float);
insert into float15 values (-12122);
insert into float15 values (-98652171);
select * from float15;
drop table float15;
