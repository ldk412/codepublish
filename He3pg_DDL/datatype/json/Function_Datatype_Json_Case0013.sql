-- @owner chenyingrui
-- @testpoint: 插入其他类型-日期，合理报错ERROR: column "id" is of type json but expression is of type date

drop table if exists test_json_13;
create  table test_json_13 (id json);
insert into test_json_13 values (date'2020-02-02');
drop table  test_json_13;