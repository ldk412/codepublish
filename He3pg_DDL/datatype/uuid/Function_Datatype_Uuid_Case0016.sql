-- @owner chenyingrui
-- @testpoint: 插入其他类型-boolean，合理报错ERROR: column "id" is of type uuid but expression is of type boolean

drop table if exists test_uuid_16;
create table test_uuid_16 (id uuid);

insert into test_uuid_16 values (TRUE);

drop table test_uuid_16;