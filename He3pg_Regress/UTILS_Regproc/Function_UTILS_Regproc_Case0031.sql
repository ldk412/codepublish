-- @testpoint: Regress, Function, UTILS_Regproc
-- @owner: wuxiaofeng 
-- 用例描述 31：验证不存在的角色（`to_regrole`）
-- 预期结果：返回 NULL，不报错
SELECT to_regrole('regress_regrole_test');
SELECT to_regrole('Nonexistent');