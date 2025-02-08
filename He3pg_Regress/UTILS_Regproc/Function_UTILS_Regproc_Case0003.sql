-- @testpoint: Regress, Function, UTILS_Regproc
-- @owner: wuxiaofeng 
-- 用例描述 3：验证 `regclass` 和 `regtype`
-- 预期结果：成功
SELECT regclass('pg_class');
SELECT regtype('int4');