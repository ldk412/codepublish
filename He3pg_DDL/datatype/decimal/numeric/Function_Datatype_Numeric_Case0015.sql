-- @owner chenyingrui
-- @testpoint:  指定标度超出左边界合理范围值

--指定标度超出左边界范围值
drop table if exists numeric_17;
create table numeric_17 (name numeric(5,-1));

drop table if exists numeric_17;
