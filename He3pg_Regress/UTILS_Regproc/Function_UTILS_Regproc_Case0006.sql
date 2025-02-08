-- @testpoint: Regress, Function, UTILS_Regproc
-- @owner: wuxiaofeng 
-- 用例描述 6：验证 `to_regclass` 和 `to_regtype`
-- 预期结果：成功
SELECT to_regclass('pg_class');
SELECT to_regtype('int4');