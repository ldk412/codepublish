-- @owner chenyingrui
-- @testpoint: 插入其他类型-布尔型，合理报错ERROR: column "id" is of type json but expression is of type boolean

drop table if exists test_json_14;
create  table test_json_14 (id json);
insert into test_json_14 values (TRUE);
drop table  test_json_14;