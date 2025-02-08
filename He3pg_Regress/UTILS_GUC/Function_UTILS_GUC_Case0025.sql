-- @testpoint: Regress, Function, UTILS_GUC
-- @owner: wuxiaofeng 
-- 用例描述 25：测试 current_setting 函数
-- 预期：成功
SELECT current_setting('nosuch.setting', true) IS NULL;
SET nosuch.setting = 'nada';
SELECT current_setting('nosuch.setting');
SELECT current_setting('nosuch.setting', false);
SELECT current_setting('nosuch.setting', true);