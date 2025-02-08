-- @testpoint: Regress, Function, DDL_Brin
-- @owner: lidiankun

-- 测试用例 2: 创建 BRIN 索引并验证
-- Step 1: 创建 BRIN 索引
CREATE INDEX brinidx ON brintest USING brin (
    byteacol,
    charcol,
    namecol,
    int8col,
    int2col,
    int4col,
    textcol,
    oidcol,
    tidcol,
    float4col,
    float8col,
    macaddrcol,
    inetcol inet_inclusion_ops,
    inetcol inet_minmax_ops,
    cidrcol inet_inclusion_ops,
    cidrcol inet_minmax_ops,
    bpcharcol,
    datecol,
    timecol,
    timestampcol,
    timestamptzcol,
    intervalcol,
    timetzcol,
    bitcol,
    varbitcol,
    numericcol,
    uuidcol,
    int4rangecol,
    lsncol,
    boxcol
) WITH (pages_per_range = 1);

-- Step 2: 验证索引是否存在
SELECT * FROM pg_indexes WHERE tablename = 'brintest' AND indexname = 'brinidx';




