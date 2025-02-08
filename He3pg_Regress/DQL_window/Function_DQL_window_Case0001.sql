-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例：环境准备

-- SQL语句
drop table if exists empsalary;
drop table if exists tenk1;
drop table if exists tenk2;
drop table if exists INT4_TBL;
drop view if exists v_window;
drop view if exists v_window;
drop table if exists numerics;
drop table if exists datetimes;
drop table if exists t1;
drop function if exists nth_value_def CASCADE;
drop function if exists logging_sfunc_nonstrict CASCADE;
drop function if exists logging_msfunc_nonstrict CASCADE;
drop function if exists logging_minvfunc_nonstrict CASCADE;

drop aggregate if exists logging_agg_nonstrict(anyelement) CASCADE;
drop aggregate if exists logging_agg_nonstrict_initcond (anyelement) CASCADE;

drop function if exists logging_sfunc_strict CASCADE;
drop function if exists logging_msfunc_strict CASCADE;
drop function if exists logging_minvfunc_strict CASCADE;

drop aggregate if exists logging_agg_strict (text) CASCADE;
drop aggregate if exists logging_agg_strict_initcond (anyelement) CASCADE;

drop function if exists pg_temp.f(group_size BIGINT) CASCADE;

drop function if exists sum_int_randrestart_minvfunc CASCADE;
drop aggregate if exists sum_int_randomrestart(int4) CASCADE;
CREATE TABLE INT4_TBL(f1 int4);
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
) ;

CREATE TABLE tenk2 (
                       unique1 	int4,
                       unique2 	int4,
                       two 	 	int4,
                       four 		int4,
                       ten			int4,
                       twenty 		int4,
                       hundred 	int4,
                       thousand 	int4,
                       twothousand int4,
                       fivethous 	int4,
                       tenthous	int4,
                       odd			int4,
                       even		int4,
                       stringu1	name,
                       stringu2	name,
                       string4		name
);
-- 预期结果：执行成功