-- @owner chenyingrui
-- @testpoint: 指定标度超出精度范围值

--指定标度超出精度范围值
drop table if exists decimal_17;
create table decimal_17 (name decimal(10,12));
drop table if exists decimal_17;
