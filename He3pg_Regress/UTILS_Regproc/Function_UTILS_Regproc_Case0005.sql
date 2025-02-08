-- @testpoint: Regress, Function, UTILS_Regproc
-- @owner: wuxiaofeng 
-- 用例描述 5：验证 `to_regproc` 和 `to_regprocedure`
-- 预期结果：成功
SELECT to_regproc('now');
SELECT to_regprocedure('abs(numeric)');