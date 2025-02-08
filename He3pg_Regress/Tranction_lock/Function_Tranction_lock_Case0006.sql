-- @testpoint: Regress, Function, Tranction_lock
-- @owner: wuxiaofeng 
-- 用例描述 6：验证递归锁定视图
-- 预期结果：成功
BEGIN TRANSACTION;
LOCK TABLE lock_view3 IN EXCLUSIVE MODE;
-- 预期结果：递归锁定 lock_view3、lock_view2、lock_tbl1 和 lock_tbl1a
SELECT relname FROM pg_locks l, pg_class c
WHERE l.relation = c.oid AND relname LIKE '%lock_%' AND mode = 'ExclusiveLock'
ORDER BY relname;
ROLLBACK;