-- @testpoint: Regress, Function, Transaction_Hs_Standby_Allowed
-- @owner: zhongshikang 
-- 取消监听
UNLISTEN a;
UNLISTEN *;
-- 预期：成功取消监听