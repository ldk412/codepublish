-- @testpoint: 修改聚合函数名符合规范
-- @owner: fanfada

--step1:创建聚合函数; expect:成功
drop aggregate if exists avg_case0009_01(float8) cascade;
create aggregate avg_case0009_01(float8)
(
    sfunc = float8_accum,
    stype = float8[],
    finalfunc = float8_avg,
    initcond = '{0,0,0}'
);

--step2:修改聚合函数名; expect:成功
alter aggregate avg_case0009_01(float8) rename to avg_case_avg_case_avg_case_avg_case_avg_case_avg_casesse0009_02;
alter aggregate avg_case_avg_case_avg_case_avg_case_avg_case_avg_casesse0009_02(float8) rename to avg_case0009_02;

--step3:清理环境; expect:成功
drop aggregate avg_case0009_02(float8);
