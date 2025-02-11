-- @owner chenyingrui
-- @testpoint: 插入右边界范围值

drop table if exists smallserial_08;
create table smallserial_08 (name smallserial);
insert into smallserial_08 values (32767);
select * from smallserial_08;
drop table smallserial_08;