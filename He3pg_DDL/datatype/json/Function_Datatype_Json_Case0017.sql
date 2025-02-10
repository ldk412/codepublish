-- @owner chenyingrui
-- @testpoint: 插入格式正确的特殊字符,合理报错ERROR: invalid input syntax for type json

drop table if exists test_json_17;
create table test_json_17 (id json);
insert into test_json_17 values ('{"@":@,"#":#,"$":$}');
drop table test_json_17;