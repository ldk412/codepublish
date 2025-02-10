-- @testpoint: Regress, Function, DDL_Create_Aggregate
-- @owner: lidiankun

--测试用例49: 清理测试环境
--Step 1:
DROP TABLE IF EXISTS test_data;
--Step 2:
DROP TABLE IF EXISTS test_data2;
--Step 3:
DROP TABLE IF EXISTS test_data3;
--Step 4:
DROP TABLE IF EXISTS test_data4;
--Step 5:
DROP TABLE IF EXISTS test_data5;
--Step 6:
DROP routine IF EXISTS aggf_trans(aggtype[], integer, integer, text) cascade;
--Step 7:
DROP routine IF EXISTS float8mi_int(float8, float8) cascade;
--Step 8:
DROP routine IF EXISTS float8mi_n(double precision, double precision) cascade;
--Step 9:
DROP routine IF EXISTS least_accum(anyelement, ANYARRAY) cascade;
--Step 10:
DROP routine IF EXISTS sum3(bigint, bigint, bigint) cascade;
--Step 11:
DROP AGGREGATE IF EXISTS default_sum(int4);
--Step 12:
DROP AGGREGATE IF EXISTS myavg(numeric);
--Step 13:
DROP AGGREGATE IF EXISTS newavg(integer);
--Step 14:
DROP AGGREGATE IF EXISTS newavg_wrong(integer);
--Step 15:
DROP AGGREGATE IF EXISTS newcnt("any");
--Step 16:
DROP AGGREGATE IF EXISTS newcnt(BIGINT);
--Step 17:
DROP AGGREGATE IF EXISTS newsum(integer);
--Step 18:
DROP AGGREGATE IF EXISTS oldcnt(BIGINT);
--Step 19:
DROP AGGREGATE IF EXISTS renamed_default_sum(integer);
--Step 20:
DROP AGGREGATE IF EXISTS sumdouble(double precision);
--Step 21:
DROP AGGREGATE IF EXISTS test_percentile_disc(double precision, anyelement);
--Step 21:
DROP TYPE IF EXISTS aggtype;