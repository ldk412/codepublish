-- @owner chenyingrui
-- @testpoint:  指定标度超出精度合理范围值

--指定标度超出精度范围值
drop table if exists numeric_17;
create table numeric_17 (name numeric(10,12));
drop table if exists numeric_17;
