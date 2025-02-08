-- @testpoint: Regress, Function, UTILS_Regproc
-- @owner: wuxiaofeng 
-- 用例描述 18：验证不存在的对象（`regproc` 和 `regprocedure`）
-- 预期失败：对象不存在
SELECT regproc('know');
SELECT regprocedure('absinthe(numeric)');