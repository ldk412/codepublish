-- @owner: opentestcase005
-- @date: 2022/11/20
-- @testpoint: date_part函数入参给interval类型的时间段
--step1:建表;expect:成功
drop table if exists t_date_part0030;
create table t_date_part0030 (clo1 interval);
--step2:插入数据;expect:成功
insert into t_date_part0030 values ('-2 years +5 months 10 days');
--step3:查询，使用date_part函数;expect:成功
select date_part('month', clo1) from t_date_part0030;
select date_part('month', interval '-2 years +5 months 10 days');
select date_part('day', clo1) from t_date_part0030;
select date_part('day', interval '-2 years +5 months 10 days');
select date_part('year', clo1) from t_date_part0030;
select date_part('year', interval '-2 years +5 months 10 days');
select date_part('hour', clo1) from t_date_part0030;
select date_part('hour', interval '-2 years +5 months 10 days');
--step4:清理环境;expect:成功
drop table if exists t_date_part0030;