-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 30：在只读事务中创建视图
-- 预期：失败（只读事务中不允许创建视图）
DROP View IF EXISTS v_comm_test;
DROP TABLE IF EXISTS comm_test;
CREATE TABLE comm_test (id INT);
BEGIN;
SET TRANSACTION READ ONLY;
CREATE VIEW v_comm_test AS SELECT * FROM comm_test;