-- @testpoint: 修改自定义函数的模式且模式存在
-- @owner: fanfada

--step1:创建模式; expect:成功
drop schema if exists sch_aggregate_case0011_01;
drop schema if exists sch_aggregate_case0011_02;
create schema sch_aggregate_case0011_01;
create schema sch_aggregate_case0011_02;

--step2:创建聚合函数; expect:成功
drop aggregate if exists sch_aggregate_case0011_01.avg_case0011(float8) cascade;
create aggregate sch_aggregate_case0011_01.avg_case0011(float8)
(
    sfunc = float8_accum,
    stype = float8[],
    finalfunc = float8_avg,
    initcond = '{0,0,0}'
);
select sch_aggregate_case0011_01.avg_case0011(8);

--step3:修改自定义函数的模式且模式存在; expect:成功
alter aggregate sch_aggregate_case0011_01.avg_case0011(float8) set schema  sch_aggregate_case0011_02;

--step4:清理环境; expect:成功
drop aggregate sch_aggregate_case0011_02.avg_case0011(float8);
drop schema sch_aggregate_case0011_01 cascade;
drop schema sch_aggregate_case0011_02 cascade;
