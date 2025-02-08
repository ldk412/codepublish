-- @testpoint: Regress, Function, UTILS_GUC
-- @owner: wuxiaofeng 
-- 用例描述 26：测试函数中无效的 SET 参数
-- 预期：失败（参数值无效）
CREATE FUNCTION func_with_bad_set() RETURNS int AS $$ SELECT 1 $$ LANGUAGE sql
SET default_text_search_config = no_such_config;
SET check_function_bodies = off;
CREATE FUNCTION func_with_bad_set() RETURNS int AS $$ SELECT 1 $$ LANGUAGE sql
SET default_text_search_config = no_such_config;
SELECT func_with_bad_set();
RESET check_function_bodies;