-- @testpoint: Regress, Function, UTILS_Regproc
-- @owner: wuxiaofeng 
-- 用例描述 14：验证带引号的 `regrole` 和 `regnamespace`
-- 预期结果：成功
SELECT regrole('"regress_regrole_test"');
SELECT regnamespace('"pg_catalog"');