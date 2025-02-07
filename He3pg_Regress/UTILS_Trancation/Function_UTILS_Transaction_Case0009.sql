-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 9：在事务中修改表并回滚
-- 预期：成功（表修改后回滚，修改未生效）
DROP TABLE IF EXISTS comm_test;
CREATE TABLE comm_test (id INT);

BEGIN;
ALTER TABLE comm_test ADD COLUMN age INT;
ROLLBACK;
-- 预期：失败（表结构未修改）
SELECT age FROM comm_test;