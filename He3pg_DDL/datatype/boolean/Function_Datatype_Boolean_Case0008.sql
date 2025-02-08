-- @owner chenyingrui
-- @testpoint: 插入无效值--中文类字符,合理报错ERROR: invalid input syntax for type boolean: "哈"

DROP TABLE IF EXISTS type_boolean08;
CREATE TABLE type_boolean08 (datev boolean);

insert into type_boolean08 values ('哈');

select * from type_boolean08;
drop table type_boolean08;