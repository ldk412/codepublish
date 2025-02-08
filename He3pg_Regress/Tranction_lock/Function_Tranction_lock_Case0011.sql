-- @testpoint: Regress, Function, Tranction_lock
-- @owner: wuxiaofeng 
-- 用例描述 11：验证无限递归检测（视图定义）
-- 预期结果：成功
CREATE VIEW lock_view7 AS SELECT * from lock_view2;
BEGIN TRANSACTION;
LOCK TABLE lock_view7 IN EXCLUSIVE MODE;
-- 预期失败：检测到无限递归
ERROR:  infinite recursion detected in rules for relation "lock_view2"
ROLLBACK;