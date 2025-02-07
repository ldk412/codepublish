-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 5：在事务中创建表并回滚
-- 预期：成功（表创建后被回滚，不会存在）
BEGIN;
CREATE TABLE temp_test (id INT);
ROLLBACK;
-- 预期：失败（表不存在）
SELECT * FROM temp_test;