-- @testpoint: Regress, Function, UTILS_Regproc
-- @owner: wuxiaofeng 
-- 用例描述 17：验证不存在的对象（`regoper` 和 `regoperator`）
-- 预期失败：对象不存在
SELECT regoper('||//');
SELECT regoperator('++(int4,int4)');