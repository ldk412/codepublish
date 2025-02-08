-- @testpoint: Regress, Function, UTILS_Expression
-- @owner: wuxiaofeng 
-- 用例描述 5：验证 `current_catalog` 和 `current_database`
-- 预期结果：成功
SELECT current_catalog = current_database();