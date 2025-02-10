-- @owner chenyingrui
-- @testpoint: 指定标度超出左边界范围值

--指定标度超出左边界范围值
drop table if exists decimal_17;
create table decimal_17 (name decimal(5,-1));

drop table if exists decimal_17;
