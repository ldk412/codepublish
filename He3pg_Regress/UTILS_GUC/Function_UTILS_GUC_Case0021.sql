-- @testpoint: Regress, Function, UTILS_GUC
-- @owner: wuxiaofeng 
-- 用例描述 21：测试 search_path 参数
-- 预期：成功
SET search_path = foo, public, not_there_initially;
SELECT current_schemas(false);
CREATE SCHEMA not_there_initially;
SELECT current_schemas(false);
DROP SCHEMA not_there_initially;
SELECT current_schemas(false);
RESET search_path;