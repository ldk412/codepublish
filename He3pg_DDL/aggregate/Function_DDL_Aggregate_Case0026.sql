-- @testpoint: 创建sfunc函数参数个数为N+2(比新聚合函数参数个数多两个),合理报错
-- @owner: fanfada

--step1:创建sfunc函数参数数量与新聚合函数一致; expect:合理报错
drop aggregate if exists a_aggregate_case0026(float8) cascade;
create aggregate a_aggregate_case0026 (float8)
(
    sfunc = float8_list_agg_transfn,
    stype = float8[],
    initcond = '{0,0,0}'
);


SELECT proname, proargtypes
FROM pg_proc
WHERE proname = 'float8_list_agg_transfn';


--step2:清理环境;expect:成功
drop aggregate if exists a_aggregate_case0026(float8) cascade;
