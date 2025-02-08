-- @testpoint: Regress, Function, UTILS_Regproc
-- @owner: wuxiaofeng 
-- 用例描述 24：验证不存在的模式（`regnamespace`）
-- 预期失败：模式不存在
SELECT regnamespace('Nonexistent');