
-- @testpoint: 所属者没有任何权限修改聚合函数名，合理报错

--step1:创建用户; expect:成功
drop user if exists u_aggregate_case0015 cascade;
create user u_aggregate_case0015 password 'zxc@1234!';

--step2:创建聚合函数; expect:成功
drop aggregate if exists avg_case0015_01(float8) cascade;
create aggregate avg_case0015_01(float8)
(
    sfunc = float8_accum,
    stype = float8[],
    finalfunc = float8_avg,
    initcond = '{0,0,0}'
);
select avg_case0015_01(8);

--step3:修改自定义函数的所属者，所属者没有任何权限; expect:成功
alter aggregate avg_case0015_01(float8) owner to u_aggregate_case0015;

--step4:设置当前用户为u_aggregate_case0015; expect:成功
set role u_aggregate_case0015 password 'zxc@1234!';

--step5:查看当前会话用户，当前用户; expect:成功
select session_user, current_user;

--step6:所有者修改聚合函数名; expect:合理报错
alter aggregate avg_case0015_01(float8) rename to avg_case0015_02;

--step7:重置当前用户; expect:成功
reset role;

--step8:清理环境; expect:成功
drop aggregate avg_case0015_01(float8);
drop user u_aggregate_case0015;