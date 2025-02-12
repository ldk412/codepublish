-- @owner chenyingrui
-- @testpoint:  指定精度超出左边界合理范围值，合理报错

--指定精度超出左边界范围1
drop table if exists numeric_17;
create table numeric_17 (name numeric(0,2));

drop table if exists numeric_17;
