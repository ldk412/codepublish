-- @owner chenyingrui
-- @testpoint: 插入无效值--字母类字符,合理报错ERROR: invalid input syntax for type boolean: "efwqwe"

DROP TABLE IF EXISTS type_boolean07;
CREATE TABLE type_boolean07 (datev boolean);
insert into type_boolean07 values ('efwqwe');

select * from type_boolean07;
drop table type_boolean07;