-- @testpoint: Regress, Function, UTILS_Regproc
-- @owner: wuxiaofeng 
-- 用例描述 13：验证 `regrole` 和 `regnamespace`
-- 预期结果：成功
CREATE ROLE regress_regrole_test;
SELECT regrole('regress_regrole_test');
SELECT regnamespace('pg_catalog');