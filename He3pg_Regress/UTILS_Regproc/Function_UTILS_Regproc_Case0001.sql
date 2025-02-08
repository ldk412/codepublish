-- @testpoint: Regress, Function, UTILS_Regproc
-- @owner: wuxiaofeng 
-- 用例描述 1：验证 `regoper` 和 `regoperator`
-- 预期结果：成功
SELECT regoper('||/');
SELECT regoperator('+(int4,int4)');