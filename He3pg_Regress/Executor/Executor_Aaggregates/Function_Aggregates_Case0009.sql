-- @testpoint: Regress, Function, Aggregates
-- @owner: zhangwenlin
-- 数据准备
DROP AGGREGATE IF EXISTS newavg(integer);
DROP AGGREGATE IF EXISTS newsum(integer);
DROP AGGREGATE IF EXISTS newcnt(*);
DROP AGGREGATE IF EXISTS newcnt("any");
DROP AGGREGATE IF EXISTS oldcnt(int8);
DROP TABLE IF EXISTS int8_tbl;
CREATE AGGREGATE newavg (
    sfunc = int4_avg_accum, basetype = int4, stype = _int8,
    finalfunc = int8_avg,
    initcond1 = '{0,0}'
    );
CREATE AGGREGATE newsum (
    sfunc1 = int4pl, basetype = int4, stype1 = int4,
    initcond1 = '0'
    );
CREATE AGGREGATE newcnt (*) (
    sfunc = int8inc, stype = int8,
    initcond = '0', parallel = safe
    );
CREATE AGGREGATE newcnt ("any") (
    sfunc = int8inc_any, stype = int8,
    initcond = '0'
    );

CREATE TABLE INT8_TBL(q1 int8, q2 int8);

-- 使用用户自定义聚合函数 newavg 计算表 onek 中列 four 的平均值，成功
SELECT newavg(four) AS avg_1 FROM onek;

-- 使用用户自定义聚合函数 newsum 计算表 onek 中列 four 的总和，成功
SELECT newsum(four) AS sum_1500 FROM onek;

-- 使用用户自定义聚合函数 newcnt 计算表 onek 中列 four 的非空值数量，成功
SELECT newcnt(four) AS cnt_1000 FROM onek;

-- 使用用户自定义聚合函数 newcnt 计算表 onek 中所有行的数量，成功
SELECT newcnt(*) AS cnt_1000 FROM onek;

-- 使用用户自定义聚合函数 oldcnt 计算表 onek 中所有行的数量，成功
SELECT oldcnt(*) AS cnt_1000 FROM onek;
