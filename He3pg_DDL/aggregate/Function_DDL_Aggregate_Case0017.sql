
-- @testpoint: 其他用户修改函数名，合理报错

--step1:创建用户; expect:成功
drop user if exists u_aggregate_case0017 cascade;
create user u_aggregate_case0017 password 'zxc@1234!';

--step2:创建聚合函数; expect:成功
drop aggregate if exists avg_case0017_01(float8) cascade;
create aggregate avg_case0017_01(float8)
(
    sfunc = float8_accum,
    stype = float8[],
    finalfunc = float8_avg,
    initcond = '{0,0,0}'
);
select avg_case0017_01(8);

--step3:设置当前用户为u_aggregate_case0017; expect:成功
set role u_aggregate_case0017 password 'zxc@1234!';

--step4:查看当前会话用户，当前用户; expect:成功
select session_user, current_user;

--step5:其他用户修改函数名; expect:合理报错
alter aggregate avg_case0017_01(float8) rename to avg_case0017_02;

--step6:重置当前用户; expect:成功
reset role;

--step7:清理环境; expect:成功
drop aggregate avg_case0017_01(float8);
drop user u_aggregate_case0017;