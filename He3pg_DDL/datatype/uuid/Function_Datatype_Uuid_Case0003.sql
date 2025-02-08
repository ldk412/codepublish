-- @owner chenyingrui
-- @testpoint: 创建行存表，合理报错ERROR: syntax error at or near "row"

drop table if exists test_uuid_03;
create table test_uuid_03 (id uuid) with(orientation=row, compression=no);

