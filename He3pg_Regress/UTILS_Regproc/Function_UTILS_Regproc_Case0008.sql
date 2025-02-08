-- @testpoint: Regress, Function, UTILS_Regproc
-- @owner: wuxiaofeng 
-- 用例描述 8：验证带模式名的 `regproc` 和 `regprocedure`
-- 预期结果：成功
SELECT regproc('pg_catalog.now');
SELECT regprocedure('pg_catalog.abs(numeric)');