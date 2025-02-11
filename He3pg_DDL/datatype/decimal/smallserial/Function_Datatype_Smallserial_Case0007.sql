-- @owner chenyingrui
-- @testpoint: 插入超出右边界范围值，合理报错


drop table if exists smallserial_07;
create table smallserial_07 (name smallserial);
insert into smallserial_07 values (32768);
drop table smallserial_07;
