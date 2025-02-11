-- @owner chenyingrui
-- @testpoint:  指定精度超出右边界合理范围值，合理报错

--指定精度超出右边界范围1000
drop table if exists numeric_17;
create table numeric_17 (name numeric(1001,2));

drop table if exists numeric_17;
