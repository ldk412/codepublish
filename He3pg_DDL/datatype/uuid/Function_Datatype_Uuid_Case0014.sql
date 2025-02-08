-- @owner chenyingrui
-- @testpoint: 插入其他类型-浮点数，合理报错ERROR: column "id" is of type uuid but expression is of type numeric

drop table if exists test_uuid_14;
create table test_uuid_14 (id uuid);

insert into test_uuid_14 values (100.999);

drop table test_uuid_14;