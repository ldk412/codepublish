-- @testpoint: Regress, Function, UTILS_Regproc
-- @owner: wuxiaofeng 
-- 用例描述 29：验证不存在的对象（带模式名的 `to_regproc` 和 `to_regprocedure`）
-- 预期结果：返回 NULL，不报错
SELECT to_regproc('ng_catalog.now');
SELECT to_regprocedure('ng_catalog.abs(numeric)');