-- @owner chenyingrui
-- @testpoint: 输入超出上限-秒值超出上限，合理报错ERROR: date/time field value out of range: "23:23:61"

drop table if exists test_time05;
create table test_time05 (name time);
insert into test_time05 values ('23:23:61');
drop table test_time05;