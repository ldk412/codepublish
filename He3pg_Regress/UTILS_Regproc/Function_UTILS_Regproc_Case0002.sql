-- @testpoint: Regress, Function, UTILS_Regproc
-- @owner: wuxiaofeng 
-- 用例描述 2：验证 `regproc` 和 `regprocedure`
-- 预期结果：成功
SELECT regproc('now');
SELECT regprocedure('abs(numeric)');