-- @testpoint: Regress, Function, Filecache_WriteParallel
-- @owner: wuxiaofeng 
-- 用例描述 2：验证创建表的并行计划
-- 预期结果：成功

Drop Table if exists tenk1;
CREATE TABLE tenk1 (
                       unique1		int4,
                       unique2		int4,
                       two			int4,
                       four		int4,
                       ten			int4,
                       twenty		int4,
                       hundred		int4,
                       thousand	int4,
                       twothousand	int4,
                       fivethous	int4,
                       tenthous	int4,
                       odd			int4,
                       even		int4,
                       stringu1	name,
                       stringu2	name,
                       string4		name
);

EXPLAIN (COSTS OFF) CREATE TABLE parallel_write AS
    SELECT length(stringu1) FROM tenk1 GROUP BY length(stringu1);