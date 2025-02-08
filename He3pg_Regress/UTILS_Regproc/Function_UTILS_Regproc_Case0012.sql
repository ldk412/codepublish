-- @testpoint: Regress, Function, UTILS_Regproc
-- @owner: wuxiaofeng 
-- 用例描述 12：验证带模式名的 `to_regclass` 和 `to_regtype`
-- 预期结果：成功
SELECT to_regclass('pg_catalog.pg_class');
SELECT to_regtype('pg_catalog.int4');