-- @testpoint: 修改聚合函数名不符合规范，合理报错
-- @owner: fanfada

--step1:创建聚合函数; expect:成功
drop aggregate if exists avg_case0010_01(float8) cascade;
create aggregate avg_case0010_01(float8)
(
    sfunc = float8_accum,
    stype = float8[],
    finalfunc = float8_avg,
    initcond = '{0,0,0}'
);

--step2:修改聚合函数名不符合规范; expect:合理报错
alter aggregate avg_case0010_01(float8) rename to avg_case0010_02;
alter aggregate avg_case0010_02(float8) rename to avg_case0010_02;
alter aggregate avg_case0010_02(float8) rename to 0010_02;
alter aggregate avg_case0010_02(float8) rename to null;
alter aggregate avg_case0010_02(float8) rename to ;

--step3:清理环境; expect:成功
drop aggregate avg_case0010_02(float8);
