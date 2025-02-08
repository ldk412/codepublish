-- @testpoint: Regress, Function, UTILS_Expression
-- @owner: wuxiaofeng 
-- 用例描述 2：验证 `current_time` 和 `localtime`
-- 预期结果：成功
SELECT now()::timetz::text = current_time::text;
SELECT now()::time::text = localtime::text;