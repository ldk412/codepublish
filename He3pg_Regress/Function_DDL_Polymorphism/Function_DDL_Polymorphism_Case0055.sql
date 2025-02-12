-- @testpoint: Regress, Function, DDL_Polymorphism
-- @owner: lidiankun

--测试用例55: 清理测试环境
--Step 1:
DROP aggregate IF EXISTS newavg(bigint) cascade;
--Step 2:
DROP aggregate IF EXISTS newcnt(bigint) cascade;
--Step 3:
DROP aggregate IF EXISTS oldcnt(bigint) cascade;