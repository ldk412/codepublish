-- @testpoint: Regress, Function, UTILS_Expression
-- @owner: wuxiaofeng 
-- 用例描述 3：验证 `current_timestamp` 和 `localtimestamp`
-- 预期结果：成功
SELECT current_timestamp = NOW();
SELECT now()::timestamp::text = localtimestamp::text;