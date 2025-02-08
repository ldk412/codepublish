-- @testpoint: Regress, Function, DDL_Bitmapops
-- @owner: lidiankun

--测试用例21: 清理测试环境
--Step 1:
drop table if exists bmscantest;
--Step 2:
drop table if exists bmscantest2;
--Step 3:
drop table if exists bmscantest_large;
--Step 4:
drop table if exists bmscantest_part;
--Step 5:
drop table if exists bmscantest_small;
--Step 6:
drop table if exists point_tbl;