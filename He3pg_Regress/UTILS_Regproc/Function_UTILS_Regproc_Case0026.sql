-- @testpoint: Regress, Function, UTILS_Regproc
-- @owner: wuxiaofeng 
-- 用例描述 26：验证不存在的对象（`to_regproc` 和 `to_regprocedure`）
-- 预期结果：返回 NULL，不报错
SELECT to_regproc('know');
SELECT to_regprocedure('absinthe(numeric)');