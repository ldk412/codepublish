-- @testpoint: Regress, Function, UTILS_Regproc
-- @owner: wuxiaofeng 
-- 用例描述 23：验证不存在的角色（`regrole`）
-- 预期失败：角色不存在
SELECT regrole('regress_regrole_test');
SELECT regrole('Nonexistent');