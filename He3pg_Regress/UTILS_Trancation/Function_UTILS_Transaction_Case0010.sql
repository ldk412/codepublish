-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 10：在事务中插入数据并提交
-- 预期：成功（数据插入后提交，数据存在）
DROP TABLE IF EXISTS comm_test;
CREATE TABLE comm_test (id INT);

BEGIN;
INSERT INTO comm_test (id) VALUES (1);
COMMIT;
-- 预期：成功（数据存在）
SELECT * FROM comm_test;