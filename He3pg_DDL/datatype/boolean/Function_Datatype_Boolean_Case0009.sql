-- @owner chenyingrui
-- @testpoint: 插入无效值--数字类字符,合理报错ERROR: invalid input syntax for type boolean: "123.456"

DROP TABLE IF EXISTS type_boolean09;
CREATE TABLE type_boolean09 (datev boolean);

insert into type_boolean09 values ('123.456');


select * from type_boolean09;
drop table type_boolean09;