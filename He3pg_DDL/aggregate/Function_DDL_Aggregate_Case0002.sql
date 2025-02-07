-- @testpoint: 聚合函数命名不符合标识符名命规范，合理报错
-- @owner: fanfada

--step1:创建聚合函数命名符合规范; expect:成功
drop aggregate if exists agg_$0002(float8) cascade;
create aggregate agg_$0002 (float8)
(
    sfunc = float8_accum,
    stype = float8[],
    finalfunc = float8_avg,
    initcond = '{0,0,0}'
);

--step2:创建聚合函数命名不符合规范（以数字或$开头）; expect:合理报错
create aggregate $0002_agg (float8)
(
    sfunc = float8_accum,
    stype = float8[],
    finalfunc = float8_avg,
    initcond = '{0,0,0}'
);
create aggregate 2000_agg (float8)
(
    sfunc = float8_accum,
    stype = float8[],
    finalfunc = float8_avg,
    initcond = '{0,0,0}'
);
--step3:清理环境; expect:成功
drop aggregate if exists agg_$0002(float8);
