-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 11：在事务中插入数据并回滚
-- 预期：成功（数据插入后回滚，数据不存在）
BEGIN;
INSERT INTO comm_test (id) VALUES (2);
ROLLBACK;
-- 预期：失败（数据不存在）
SELECT * FROM comm_test WHERE id = 2;