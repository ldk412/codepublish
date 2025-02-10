-- @testpoint: Regress, Function, Transaction_Hs_Standby_Disallowed
-- @owner: zhongshikang
-- 执行锁操作
BEGIN;
LOCK hs1;
-- 预期成功
COMMIT;
BEGIN;
LOCK hs1 IN SHARE UPDATE EXCLUSIVE MODE;
-- 预期成功
COMMIT;
BEGIN;
LOCK hs1 IN SHARE MODE;
-- 预期成功
COMMIT;
BEGIN;
LOCK hs1 IN SHARE ROW EXCLUSIVE MODE;
-- 预期成功
COMMIT;
BEGIN;
LOCK hs1 IN EXCLUSIVE MODE;
-- 预期成功
COMMIT;
BEGIN;
LOCK hs1 IN ACCESS EXCLUSIVE MODE;
-- 预期成功
COMMIT;