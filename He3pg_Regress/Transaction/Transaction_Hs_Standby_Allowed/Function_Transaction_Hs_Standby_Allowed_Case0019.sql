-- @testpoint: Regress, Function, Transaction_Hs_Standby_Allowed
-- @owner: zhongshikang 
-- 锁定表
BEGIN;
LOCK hs1 IN ACCESS SHARE MODE;
LOCK hs1 IN ROW SHARE MODE;
LOCK hs1 IN ROW EXCLUSIVE MODE;
COMMIT;
-- 预期：成功锁定表