-- @testpoint: 通过call方式调用创建的聚合函数,合理报错
-- @owner: fanfada

--step1:创建聚合函数; expect:成功
drop aggregate if exists avg_case0007(float8) cascade;
create aggregate avg_case0007(float8)
(
    sfunc = float8_accum,
    stype = float8[],
    finalfunc = float8_avg,
    initcond = '{0,0,0}'
);

--step2:通过call方式调用创建的聚合函数; expect:合理报错
call avg_case0007(8);

--step3:清理环境; expect:成功
drop aggregate avg_case0007(float8);
