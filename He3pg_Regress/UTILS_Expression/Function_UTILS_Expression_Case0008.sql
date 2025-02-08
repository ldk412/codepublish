-- @testpoint: Regress, Function, UTILS_Expression
-- @owner: wuxiaofeng 
-- 用例描述 8：验证 `current_schema`（设置 `search_path` 为 `pg_catalog`）
-- 预期结果：成功
SET search_path = 'pg_catalog';
SELECT current_schema;