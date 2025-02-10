-- @owner chenyingrui
-- @testpoint: 插入其他类型-bytea，合理报错ERROR: column "id" is of type json but expression is of type bytea

drop table if exists test_json_15;
create  table test_json_15 (id json);
insert into test_json_15 values (decode('DEADBEEF', 'hex'));
drop table  test_json_15;