-- @testpoint: Regress, Function, UTILS_Expression
-- @owner: wuxiaofeng 
-- 用例描述 1：验证 `current_date`
-- 预期结果：成功
SELECT date(now())::text = current_date::text;