-- @owner chenyingrui
-- @testpoint: 创建临时行存表,合理报错ERROR: syntax error at or near "row"

drop table if exists test_uuid_22;
create temporary table test_uuid_22 (id uuid) with(orientation=row, compression=no);