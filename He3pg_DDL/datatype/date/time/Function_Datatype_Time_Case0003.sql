-- @owner chenyingrui
-- @testpoint: 输入超出上限-小时超出上限，合理报错ERROR: date/time field value out of range: "25:00:00"

drop table if exists test_time03;
create table test_time03 (name time);
insert into test_time03 values ('25:00:00');
drop table test_time03;