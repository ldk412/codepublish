-- @testpoint: Regress, Function, UTILS_Expression
-- @owner: wuxiaofeng 
-- 用例描述 4：验证 `current_timestamp` 的精度
-- 预期结果：成功
SELECT length(current_timestamp::text) >= length(current_timestamp(0)::text);