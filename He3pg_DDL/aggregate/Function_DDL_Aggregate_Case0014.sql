-- @testpoint: 修改自定义函数的所属者，所属者不存在，合理报错
-- @owner: fanfada

--step1:创建用户; expect:成功
drop user if exists u_aggregate_case0014;
create user u_aggregate_case0014  password 'zxc@1234!';

--step2:创建聚合函数; expect:成功
drop aggregate if exists avg_case0014(float8) cascade;
create aggregate avg_case0014(float8)
(
    sfunc = float8_accum,
    stype = float8[],
    finalfunc = float8_avg,
    initcond = '{0,0,0}'
);
select avg_case0014(8);

--step3:修改自定义函数的所属者，所属者不存在; expect:合理报错
alter aggregate avg_case0014(float8) owner to u_aggregate_case0014_01;

--step4:清理环境; expect:成功
drop aggregate avg_case0014(float8);
drop user u_aggregate_case0014;
