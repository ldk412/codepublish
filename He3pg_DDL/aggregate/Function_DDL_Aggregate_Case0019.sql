-- @testpoint: 新所有者没有该函数所属模式的CREATE权限,合理报错
-- @owner: fanfada

--step1:创建用户; expect:成功
drop user if exists u_aggregate_case0019;
create user u_aggregate_case0019 password 'zxc@1234!';

--step2:创建模式; expect:成功
drop schema if exists sch_aggregate_case0019;
create schema sch_aggregate_case0019;

--step3:创建聚合函数; expect:成功
drop aggregate if exists avg_case0019(float8) cascade;
create aggregate avg_case0019(float8)
(
    sfunc = float8_accum,
    stype = float8[],
    finalfunc = float8_avg,
    initcond = '{0,0,0}'
);
select avg_case0019(8);

select avg_case0019(value)
from (values (8), (10), (12), (14)) as numbers(value);


--step4:修改自定义函数的所属者; expect:成功
alter aggregate avg_case0019(float8) owner to u_aggregate_case0019;

--step5:设置当前用户为u_aggregate_case0019; expect:成功
set role u_aggregate_case0019;

--step6:查看当前会话用户，当前用户; expect:成功
select session_user, current_user;

--step7:所有者修改聚合函数名的模式名; expect:合理报错
alter aggregate avg_case0019(float8) set schema sch_aggregate_case0019;

--step8:重置当前用户; expect:成功
reset role;

--step9:清理环境; expect:成功
drop aggregate avg_case0019(float8);
drop schema sch_aggregate_case0019;
drop user u_aggregate_case0019;
