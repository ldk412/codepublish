-- @testpoint: Regress, Function, UTILS_Regproc
-- @owner: wuxiaofeng 
-- 用例描述 21：验证不存在的对象（带模式名的 `regproc` 和 `regprocedure`）
-- 预期失败：对象不存在
SELECT regproc('ng_catalog.now');
SELECT regprocedure('ng_catalog.abs(numeric)');