-- @testpoint: Regress, Function, UTILS_GUC
-- @owner: wuxiaofeng 
-- 用例描述 24：测试函数中使用 SET 和错误处理
-- 预期：成功
CREATE OR REPLACE FUNCTION myfunc(int) RETURNS text AS $$
BEGIN
    SET work_mem = '2MB';
    PERFORM 1/$1;
    RETURN current_setting('work_mem');
END $$
LANGUAGE plpgsql
SET work_mem = '1MB';
SELECT myfunc(0);
SELECT current_setting('work_mem');
SELECT myfunc(1), current_setting('work_mem');