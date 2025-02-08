-- @testpoint: Regress, Function, UTILS_Expression
-- @owner: wuxiaofeng 
-- 用例描述 7：验证 `current_schema`（设置 `search_path`）
-- 预期结果：成功
SET search_path = 'notme';
SELECT current_schema;