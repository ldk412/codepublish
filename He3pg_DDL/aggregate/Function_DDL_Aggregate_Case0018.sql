
-- @testpoint: 新所有者拥有该函数所属模式的CREATE权限

--step1:创建用户; expect:成功
drop user if exists u_aggregate_case0018 cascade;
create user u_aggregate_case0018 password 'zxc@1234!';

--step2:创建模式; expect:成功
drop schema if exists sch_aggregate_case0018;
create schema sch_aggregate_case0018;

--step3:创建聚合函数; expect:成功
drop aggregate if exists avg_case0018(float8) cascade;
create aggregate avg_case0018(float8)
(
    sfunc = float8_accum,
    stype = float8[],
    finalfunc = float8_avg,
    initcond = '{0,0,0}'
);
select avg_case0018(8);

--step4:所属者对函数所在模式有CREATE权限;; expect:成功
grant create on schema sch_aggregate_case0018 to u_aggregate_case0018;

--step5:修改自定义函数的所属者; expect:成功
alter aggregate avg_case0018(float8) owner to u_aggregate_case0018;

--step6:设置当前用户为u_aggregate_case0018; expect:成功
set role u_aggregate_case0018 password 'zxc@1234!';

--step7:查看当前会话用户，当前用户; expect:成功
select session_user, current_user;

--step8:所有者修改聚合函数名的模式名; expect:成功
alter aggregate avg_case0018(float8) set schema sch_aggregate_case0018;

--step9:重置当前用户; expect:成功
reset role;

--step10:收回权限; expect:成功
revoke create on schema public,sch_aggregate_case0018 from u_aggregate_case0018;

--step11:清理环境; expect:成功
drop aggregate sch_aggregate_case0018.avg_case0018(float8);
drop schema sch_aggregate_case0018;
drop user u_aggregate_case0018;