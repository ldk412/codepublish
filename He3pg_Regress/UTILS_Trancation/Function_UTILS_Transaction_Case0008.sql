-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 8：在事务中修改表并提交
-- 预期：成功（表修改后提交，修改生效）
DROP TABLE IF EXISTS comm_test;
CREATE TABLE comm_test (id INT);

--测试开始
BEGIN;
ALTER TABLE comm_test ADD COLUMN name VARCHAR(50);
COMMIT;
-- 预期：成功（表结构已修改）
SELECT * FROM comm_test;