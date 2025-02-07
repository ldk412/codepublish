-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 31：在事务中删除视图并提交
-- 预期：成功（视图删除后提交，视图不存在）
DROP TABLE IF EXISTS comm_test;
CREATE TABLE comm_test (id INT);

BEGIN;
DROP VIEW v_comm_test;
COMMIT;
-- 预期：失败（视图不存在）
SELECT * FROM v_comm_test;