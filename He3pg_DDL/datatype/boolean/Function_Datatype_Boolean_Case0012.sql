-- @owner chenyingrui
-- @testpoint: 插入空值--空字符串 合理报错 ERROR: invalid input syntax for type boolean: ""

DROP TABLE IF EXISTS type_boolean12;
CREATE TABLE type_boolean12 (datev boolean);

insert into type_boolean12 values ('');

select * from type_boolean12;
drop table type_boolean12;