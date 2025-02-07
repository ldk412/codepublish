-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 29：在事务中创建视图并回滚
-- 预期：成功（视图创建后回滚，视图不存在）
DROP TABLE IF EXISTS comm_test;
CREATE TABLE comm_test (id INT);

BEGIN;
CREATE VIEW v_comm_test AS SELECT * FROM comm_test;
ROLLBACK;
-- 预期：失败（视图不存在）
SELECT * FROM v_comm_test;