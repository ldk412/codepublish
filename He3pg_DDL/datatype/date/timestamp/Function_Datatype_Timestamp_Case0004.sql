-- @owner chenyingrui
-- @testpoint: 输入上下限--上限

drop table if exists test_timestamp04;
create table test_timestamp04 (name timestamp);
insert into test_timestamp04 values ('9999-12-31 11:22:33.456');
select * from test_timestamp04;
drop table if exists test_timestamp04;