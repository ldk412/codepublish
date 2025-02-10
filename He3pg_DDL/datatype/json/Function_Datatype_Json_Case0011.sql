-- @owner chenyingrui
-- @testpoint: 插入其他类型-整数，合理报错ERROR: column "id" is of type json but expression is of type integer

drop table if exists test_json_11;
create  table test_json_11 (id json);
insert into test_json_11 values (10000);
drop table  test_json_11;