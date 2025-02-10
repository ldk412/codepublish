-- @testpoint: Regress, Function, Transaction_Hs_Standby_Disallowed
-- @owner: zhongshikang
-- 创建临时表
create temporary table hstemp1 (col1 integer);
-- 预期成功
-- 执行 DROP TABLE 操作
BEGIN;
drop table hs2;
-- 预期成功
ROLLBACK;
-- 执行 CREATE TABLE 操作
BEGIN;
create table hs4 (col1 integer);
-- 预期成功
ROLLBACK;