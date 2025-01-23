
-- @testpoint: 结合timecapsule
-- @owner yuchen

--step1: 建表; expect: 成功
drop table if exists t_select_into_0044_1;
create table t_select_into_0044_1 (idx integer, snaptime timestamp, snapcsn bigint, timeDesc character(100));

--step2: 插入数据; expect: 成功
insert into t_select_into_0044_1 select 1, now(),3, 'time1';
insert into t_select_into_0044_1 select 2, now(),3, 'time2';
insert into t_select_into_0044_1 select 3, now(),3, 'time3';
insert into t_select_into_0044_1 select 4, now(),3, 'time4';

--step3: 删除表数据; expect: 成功
delete from t_select_into_0044_1 where 1=1;

--step4: 闪回查询表数据并将结果插入到表; expect: 成功
select * into t_select_into_0044_2 from t_select_into_0044_1 timecapsule;

--step5: 清理环境; expect: 成功
drop table if exists t_select_into_0044_1;
drop table if exists t_select_into_0044_2;