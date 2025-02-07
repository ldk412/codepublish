-- @testpoint: 创建sfunc函数参数数量与新聚合函数一致,合理报错
-- @owner: fanfada

--step1:创建sfunc函数参数数量与新聚合函数一致; expect:合理报错
drop aggregate if exists a_aggregate_case0025(float8) cascade;
create aggregate a_aggregate_case0025 (float8)
(
    sfunc = float8,
    stype = float8[],
    finalfunc = float8_avg,
    initcond = '{0,0,0}'
);

--step2:清理环境;expect:成功
drop aggregate if exists a_aggregate_case0025(float8) cascade;
