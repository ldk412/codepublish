-- @testpoint: Regress, Function, UTILS_Regproc
-- @owner: wuxiaofeng 
-- 用例描述 33：验证无效的名称语法（`regrole` 和 `regnamespace`）
-- 预期失败：无效的名称语法
SELECT regrole('foo.bar');
SELECT regnamespace('foo.bar');