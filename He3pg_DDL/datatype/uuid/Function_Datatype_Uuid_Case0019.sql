-- @owner chenyingrui
-- @testpoint: 插入非法字符,合理报错ERROR: invalid input syntax for type uuid: "……（*（%……&"

drop table if exists test_uuid_19;
create table test_uuid_19 (id uuid);
insert into test_uuid_19 values ('……（*（%……&');
drop table test_uuid_19;