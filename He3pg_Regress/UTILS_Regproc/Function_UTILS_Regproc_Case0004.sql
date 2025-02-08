-- @testpoint: Regress, Function, UTILS_Regproc
-- @owner: wuxiaofeng 
-- 用例描述 4：验证 `to_regoper` 和 `to_regoperator`
-- 预期结果：成功
SELECT to_regoper('||/');
SELECT to_regoperator('+(int4,int4)');