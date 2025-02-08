-- @testpoint: Regress, Function, Tranction_lock
-- @owner: wuxiaofeng 
-- 用例描述 4：验证锁定视图
-- 预期结果：成功
BEGIN TRANSACTION;
LOCK TABLE lock_view1 IN EXCLUSIVE MODE;
-- 预期结果：锁定 lock_view1 和 lock_tbl1
SELECT relname FROM pg_locks l, pg_class c
WHERE l.relation = c.oid AND relname LIKE '%lock_%' AND mode = 'ExclusiveLock'
ORDER BY relname;
ROLLBACK;