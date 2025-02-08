-- @owner chenyingrui
-- @testpoint: 输入超出日期上下限，合理报错

drop table if exists test_date03;
create table test_date03 (name date);
--合理报错ERROR: date/time field value out of range: "0000-00-00"
insert into test_date03 values ('0000-00-00');
--合理报错ERROR: date/time field value out of range: "9999-12-32"
insert into test_date03 values ('9999-12-32');
drop table test_date03;
