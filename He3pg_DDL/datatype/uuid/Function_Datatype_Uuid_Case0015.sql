-- @owner chenyingrui
-- @testpoint: 插入其他类型-日期，合理报错ERROR: column "id" is of type uuid but expression is of type date

drop table if exists test_uuid_15;
create table test_uuid_15 (id uuid);

insert into test_uuid_15 values (date'2020-02-02');

drop table test_uuid_15;