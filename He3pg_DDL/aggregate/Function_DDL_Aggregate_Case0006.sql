-- @testpoint: 状态值的初始设置为null
-- @owner: fanfada
--step1:状态值的初始设置为null; expect:合理报错
drop aggregate if exists avg_case0006(float8) cascade;
create aggregate avg_case0006
(
    basetype = float8,
    sfunc = float8_accum,
    stype = float8[],
    finalfunc = float8_avg,
    initcond = null
);

--step2:清理环境; expect:成功
drop aggregate avg_case0006(float8) cascade;
