-- @owner chenyingrui
-- @testpoint: 插入其他类型-整数，合理报错ERROR: column "id" is of type uuid but expression is of type integer

drop table if exists test_uuid_13;
create table test_uuid_13 (id uuid);

insert into test_uuid_13 values (10000);

drop table test_uuid_13;