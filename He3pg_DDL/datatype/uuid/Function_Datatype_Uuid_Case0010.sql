-- @owner chenyingrui
-- @testpoint: 插入非法空值，合理报错ERROR: invalid input syntax for type uuid: " "

drop table if exists test_uuid_10;
create table test_uuid_10 (c1 int,c2 uuid);
insert into test_uuid_10 values (1,' ');
drop table test_uuid_10;