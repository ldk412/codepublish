-- @testpoint: Regress, Function, UTILS_Regproc
-- @owner: wuxiaofeng 
-- 用例描述 34：验证无效的名称语法（`to_regrole` 和 `to_regnamespace`）
-- 预期失败：无效的名称语法
SELECT to_regrole('foo.bar');
SELECT to_regnamespace('foo.bar');