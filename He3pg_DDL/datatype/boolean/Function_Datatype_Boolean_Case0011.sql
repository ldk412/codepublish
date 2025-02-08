-- @owner chenyingrui
-- @testpoint: 插入空值--null 插入成功

DROP TABLE IF EXISTS type_boolean11;
CREATE TABLE type_boolean11 (datev boolean);
insert into type_boolean11 values (null);

select * from type_boolean11;
drop table type_boolean11;