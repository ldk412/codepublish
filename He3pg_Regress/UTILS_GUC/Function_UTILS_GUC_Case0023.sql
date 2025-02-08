-- @testpoint: Regress, Function, UTILS_GUC
-- @owner: wuxiaofeng 
-- 用例描述 23：测试函数中使用 SET LOCAL
-- 预期：成功
CREATE OR REPLACE FUNCTION myfunc(int) RETURNS text AS $$
BEGIN
    SET LOCAL work_mem = '2MB';
    RETURN current_setting('work_mem');
END $$
LANGUAGE plpgsql
SET work_mem = '1MB';
SELECT myfunc(0), current_setting('work_mem');
ALTER FUNCTION myfunc(int) RESET ALL;
SELECT myfunc(0), current_setting('work_mem');
SET work_mem = '3MB';