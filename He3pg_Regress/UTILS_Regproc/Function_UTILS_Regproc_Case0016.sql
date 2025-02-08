-- @testpoint: Regress, Function, UTILS_Regproc
-- @owner: wuxiaofeng 
-- 用例描述 16：验证带引号的 `to_regrole` 和 `to_regnamespace`
-- 预期结果：成功
SELECT to_regrole('"regress_regrole_test"');
SELECT to_regnamespace('"pg_catalog"');