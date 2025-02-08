-- @testpoint: Regress, Function, UTILS_Regproc
-- @owner: wuxiaofeng 
-- 用例描述 32：验证不存在的模式（`to_regnamespace`）
-- 预期结果：返回 NULL，不报错
SELECT to_regnamespace('Nonexistent');