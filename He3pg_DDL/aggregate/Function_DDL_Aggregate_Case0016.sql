
-- @testpoint: 所属者对函数所在模式有CREATE权限此时修改聚合函数名

--step1:创建用户; expect:成功
drop user if exists u_aggregate_case0016 cascade;
create user u_aggregate_case0016 password 'zxc@1234!';

--step2:创建聚合函数; expect:成功
drop aggregate if exists avg_case0016_01(float8) cascade;
create aggregate avg_case0016_01(float8)
(
    sfunc = float8_accum,
    stype = float8[],
    finalfunc = float8_avg,
    initcond = '{0,0,0}'
);
select avg_case0016_01(8);

--step3:所属者对函数所在模式有CREATE权限;; expect:成功
grant create on schema public to u_aggregate_case0016;

--step4:修改自定义函数的所属者; expect:成功
alter aggregate avg_case0016_01(float8) owner to u_aggregate_case0016;

--step5:设置当前用户为u_aggregate_case0016; expect:成功
set role u_aggregate_case0016 password 'zxc@1234!';

--step6:查看当前会话用户，当前用户; expect:成功
select session_user, current_user;

--step7:所有者修改聚合函数名; expect:成功
alter aggregate avg_case0016_01(float8) rename to avg_case0016_02;

--step8:重置当前用户; expect:成功
reset role;

--step9:收回权限; expect:成功
revoke create on schema public from u_aggregate_case0016;

--ste10:清理环境; expect:成功
drop aggregate avg_case0016_02(float8);
drop user u_aggregate_case0016;