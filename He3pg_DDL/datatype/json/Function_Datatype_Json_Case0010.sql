-- @owner chenyingrui
-- @testpoint: 插入其他类型-字符串，合理报错ERROR: invalid input syntax for type json

drop table if exists test_json_10;
create  table test_json_10 (id json);
insert into test_json_10 values ('test');
drop table  test_json_10;