-- @testpoint: Regress, Function, UTILS_SystemView
-- @owner: wuxiaofeng 
-- 用例描述10：检查 pg_settings 中的 planner 设置
-- 预期结果：成功（查询结果应列出所有 planner 设置）
SELECT name, setting FROM pg_settings WHERE name LIKE 'enable%';