-- @testpoint: Regress, Function, DDL_Polymorphism
-- @owner: lidiankun

--测试用例54: 清理测试环境
--Step 1:
DROP TABLE IF EXISTS int4_tbl;
--Step 2:
DROP TABLE IF EXISTS int8_tbl;
--Step 3:
DROP TABLE IF EXISTS t;
--Step 4:
DROP routine IF EXISTS add_group(grp anyarray, ad anyelement, size integer) cascade;
--Step 5:
DROP routine IF EXISTS array_cat_accum_sfunc(anyarray,anyarray) cascade;
--Step 6:
DROP routine IF EXISTS bleat(integer) cascade;
--Step 7:
DROP routine IF EXISTS concat(text,anyarray) cascade;
--Step 8:
DROP routine IF EXISTS dfunc(a anyarray, b anyarray, flag boolean) cascade;
--Step 9:
DROP routine IF EXISTS dfunc(anyelement,anyelement,boolean) cascade;
--Step 10:
DROP routine IF EXISTS ffnp(integer[]) cascade;
--Step 11:
DROP routine IF EXISTS ffp(anyarray) cascade;
--Step 12:
DROP routine IF EXISTS first_el(anyarray) cascade;
--Step 13:
DROP routine IF EXISTS int4_avg(integer[], integer) cascade;
--Step 14:
DROP routine IF EXISTS sql_if(boolean,anyelement,anyelement) cascade;
--Step 15:
DROP routine IF EXISTS stfnp(anyarray) cascade;
DROP routine IF EXISTS stfnp(integer[]) cascade;
DROP routine IF EXISTS sum3(anyelement,anyelement,anyelement) cascade;
--Step 16:
DROP routine IF EXISTS tf1p(anyarray,integer) cascade;
DROP routine IF EXISTS stfp(anyarray) cascade;
--Step 17:
DROP routine IF EXISTS tf2p(integer[],anyelement) cascade;
--Step 18:
DROP routine IF EXISTS tfnp(integer[],integer) cascade;
--Step 19:
DROP routine IF EXISTS tfp(anyarray,anyelement) cascade;

