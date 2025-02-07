-- @testpoint: 状态转换函数与入参不符，合理报错
-- @owner: fanfada

--step1:创建一个聚合函数,状态转换函数与入参不符; expect:合理报错
drop aggregate if exists avg_case0005(float8) cascade;
create aggregate avg_case0005
(
    basetype = float8,
    sfunc = float8_accum,
    stype = float8[],
    finalfunc = float8_avg,
    initcond = '{0,0,0}'
);
select avg_case0005(8,4,6);

--step2:清理环境; expect:成功
drop aggregate avg_case0005(float8) cascade;
