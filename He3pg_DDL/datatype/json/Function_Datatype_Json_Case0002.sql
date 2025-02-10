-- @owner chenyingrui
-- @testpoint: 创建普通行存表，插入数据，合理报错ERROR: syntax error at or near "row"

drop table if exists test_json_02;
create table test_json_02 (id json) with(orientation=row,compression=no);
