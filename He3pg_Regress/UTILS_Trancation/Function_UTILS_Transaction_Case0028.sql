-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 28：在事务中创建视图并提交
-- 预期：成功（视图创建后提交，视图存在）
DROP View IF EXISTS v_comm_test;
DROP TABLE IF EXISTS comm_test;
CREATE TABLE comm_test (id INT);

BEGIN;
CREATE VIEW v_comm_test AS SELECT * FROM comm_test;
COMMIT;
-- 预期：成功（视图存在）
SELECT * FROM v_comm_test;

