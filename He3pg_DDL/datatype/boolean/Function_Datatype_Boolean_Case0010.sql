-- @owner chenyingrui
-- @testpoint: 插入无效值--空,合理报错ERROR: syntax error at or near ")"

DROP TABLE IF EXISTS type_boolean10;
CREATE TABLE type_boolean10 (datev boolean);

insert into type_boolean10 values ();

select * from type_boolean10;
drop table type_boolean10;