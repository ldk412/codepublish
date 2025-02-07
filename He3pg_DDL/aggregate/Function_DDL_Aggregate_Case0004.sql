-- @testpoint: 创建一个聚合函数,输入类型符合要求
-- @owner: fanfada

--step1:创建一个聚合函数,输入类型符合要求; expect:成功
drop aggregate if exists avg_case0004(float8) cascade;
create aggregate avg_case0004
(
    basetype = float8,
    sfunc = float8_accum,
    stype = float8[],
    finalfunc = float8_avg,
    initcond = '{0,0,0}'
);
select avg_case0004(8.6);
--step2:清理环境; expect:成功
drop aggregate avg_case0004(float8) cascade;
