-- @owner chenyingrui
-- @testpoint: 插入非法空值,合理报错ERROR: invalid input syntax for type json

drop table if exists test_json_07;
create table test_json_07 (c1 int,c2 json);
insert into test_json_07 values (1,' ');
drop table test_json_07;