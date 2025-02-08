-- @testpoint: Regress, Function, UTILS_Regproc
-- @owner: wuxiaofeng 
-- 用例描述 9：验证带模式名的 `regclass` 和 `regtype`
-- 预期结果：成功
SELECT regclass('pg_catalog.pg_class');
SELECT regtype('pg_catalog.int4');