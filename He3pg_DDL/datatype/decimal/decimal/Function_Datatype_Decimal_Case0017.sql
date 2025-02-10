-- @owner chenyingrui
-- @testpoint: 不指定精度，插入负浮点数

drop table if exists decimal_19;
create table decimal_19 (name decimal);
insert into decimal_19 values (-12122.23);
insert into decimal_19 values (-0.0001);
select * from decimal_19;
drop table decimal_19;
