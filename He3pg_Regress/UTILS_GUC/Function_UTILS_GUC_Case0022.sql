-- @testpoint: Regress, Function, UTILS_GUC
-- @owner: wuxiaofeng 
-- 用例描述 22：测试函数局部 GUC 设置
-- 预期：成功
SET work_mem = '3MB';
CREATE FUNCTION report_guc(text) RETURNS text AS
$$ SELECT current_setting($1) $$ LANGUAGE sql
SET work_mem = '1MB';
SELECT report_guc('work_mem'), current_setting('work_mem');
ALTER FUNCTION report_guc(text) SET work_mem = '2MB';
SELECT report_guc('work_mem'), current_setting('work_mem');
ALTER FUNCTION report_guc(text) RESET ALL;
SELECT report_guc('work_mem'), current_setting('work_mem');