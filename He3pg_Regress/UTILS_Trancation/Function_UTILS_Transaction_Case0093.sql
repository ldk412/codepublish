-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 93：在事务中创建类型并提交
-- 预期：成功（类型创建后提交，类型存在）
BEGIN;
CREATE TYPE type_comm_test AS (id INT, name TEXT);
COMMIT;
-- 预期：成功（类型存在）
SELECT * FROM pg_type WHERE typname = 'type_comm_test';