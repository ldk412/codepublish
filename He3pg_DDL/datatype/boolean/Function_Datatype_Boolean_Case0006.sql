-- @owner chenyingrui
-- @testpoint: 插入有效值--有效假值--数字类

DROP TABLE IF EXISTS type_boolean06;
CREATE TABLE type_boolean06 (datev boolean);

--有效假值
insert into type_boolean06 values ('0');
insert into type_boolean06 values ((0)::BOOLEAN);


select * from type_boolean06;
drop table type_boolean06;
