-- @testpoint: Regress, Function, Transaction_Hs_Standby_Disallowed
-- @owner: zhongshikang
-- 开始并提交读写事务
begin transaction read write;
-- 预期成功
commit;
-- 预期成功