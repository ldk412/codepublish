-- @testpoint: Regress, Function, Tranction_lock
-- @owner: wuxiaofeng 
-- 用例描述 12：验证锁定继承表
-- 预期结果：成功
CREATE TABLE lock_tbl2 (b BIGINT) INHERITS (lock_tbl1);
CREATE TABLE lock_tbl3 () INHERITS (lock_tbl2);
BEGIN TRANSACTION;
LOCK TABLE lock_tbl1 * IN ACCESS EXCLUSIVE MODE;
ROLLBACK;