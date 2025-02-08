-- @owner chenyingrui
-- @testpoint: 插入其他类型-字符串，合理报错ERROR: column "id" is of type uuid but expression is of type bytea

drop table if exists test_uuid_17;
create table test_uuid_17 (id uuid);

insert into test_uuid_17 values (decode('DEADBEEF', 'hex'));

drop table test_uuid_17;