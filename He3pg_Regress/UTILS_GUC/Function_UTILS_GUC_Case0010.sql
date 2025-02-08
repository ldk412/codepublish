-- @testpoint: Regress, Function, UTILS_GUC
-- @owner: wuxiaofeng 
-- 用例描述 10：在事务中使用 SET LOCAL 设置 datestyle
-- 预期：成功
BEGIN;
SET LOCAL datestyle = 'SQL';
SHOW datestyle;
COMMIT;