-- @owner chenyingrui
-- @testpoint: 指定精度超出左边界范围，合理报错ERROR: NUMERIC precision 0 must be between 1 and 1000

--指定精度超出左边界范围1
drop table if exists decimal_17;
create table decimal_17 (name decimal(0,2));

drop table if exists decimal_17;
