-- @testpoint: Regress, Function, Transaction_Hs_Standby_Disallowed
-- @owner: zhongshikang
-- 依赖Transaction_Hs_Standby_Allowed 先执行
-- 执行 SELECT FOR SHARE
select * from hs1 FOR SHARE;
-- 预期成功
-- 执行 SELECT FOR UPDATE
select * from hs1 FOR UPDATE;
-- 预期成功