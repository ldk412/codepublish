-- @testpoint: Regress, Function, UTILS_Regproc
-- @owner: wuxiaofeng 
-- 用例描述 19：验证不存在的对象（`regclass` 和 `regtype`）
-- 预期失败：对象不存在
SELECT regclass('pg_classes');
SELECT regtype('int3');