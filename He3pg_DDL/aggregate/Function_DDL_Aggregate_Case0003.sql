
-- @testpoint: 创建一个聚合函数,输入类型为小写any,合理报错

--step1:创建一个聚合函数,输入类型为小写any; expect:合理报错
drop aggregate if exists agg_0003_1(float8) cascade;
create aggregate agg_0003_1
(
    basetype = "any",
    sfunc = float8_accum,
    stype = "any",
    initcond = '{0,0,0}'
);

create aggregate agg_0003_2(float8)
(
    basetype = "any",
    sfunc = float8_accum,
    stype = float8[],
    initcond = '{0,0,0}'
);

create aggregate agg_0003_3("any")
(
    sfunc = float8_accum,
    stype = float8[],
    initcond = '{0,0,0}'
);
