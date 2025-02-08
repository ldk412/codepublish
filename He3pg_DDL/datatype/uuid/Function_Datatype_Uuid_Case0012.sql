-- @owner chenyingrui
-- @testpoint: 插入其他类型-字符串，合理报错ERROR: invalid input syntax for type uuid: "test"

drop table if exists test_uuid_12;
create table test_uuid_12 (id uuid);
insert into test_uuid_12 values ('test');
drop table test_uuid_12;