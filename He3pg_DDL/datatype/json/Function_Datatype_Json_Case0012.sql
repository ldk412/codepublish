-- @owner chenyingrui
-- @testpoint: 插入其他类型-浮点数，合理报错ERROR: column "id" is of type json but expression is of type numeric

drop table if exists test_json_12;
create  table test_json_12 (id json);
insert into test_json_12 values (100.999);
drop table  test_json_12;