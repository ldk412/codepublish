-- @owner chenyingrui
-- @testpoint: 输入超出上限-分钟值超出上限，合理报错ERROR: date/time field value out of range: "23:60:00"

drop table if exists test_time04;
create table test_time04 (name time);
insert into test_time04 values ('23:60:00');
drop table test_time04;