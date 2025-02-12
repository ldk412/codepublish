-- @owner: opentestcase005
-- @date: 2022/11/20
-- @testpoint: date_part函数入参为reltime类型的时间段
--step1:建表;expect:成功
drop table if exists test_date01;
create table test_date01 (clo1 reltime);
--step2:插入数据;expect:成功
insert into test_date01 values ('-13 months -10 hours');
--step3:查询，使用date_part函数;expect:成功
select date_part('month', clo1) from test_date01;
select date_part('month', reltime '-13 months -10 hours');
select date_part('day', clo1) from test_date01;
select date_part('day', reltime '-13 months -10 hours');
select date_part('year', clo1) from test_date01;
select date_part('year', reltime '-13 months -10 hours');
select date_part('hour', clo1) from test_date01;
select date_part('hour', reltime '-13 months -10 hours');
--step4:清理环境;expect:成功
drop table if exists test_date01;