-- @owner chenyingrui
-- @testpoint: 指定精度超出右边界范围，合理报错ERROR: NUMERIC precision 1001 must be between 1 and 1000

--指定精度超出右边界范围1000
drop table if exists decimal_17;
create table decimal_17 (name decimal(1001,2));

drop table if exists decimal_17;
