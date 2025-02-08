-- @testpoint: Regress, Function, UTILS_Regproc
-- @owner: wuxiaofeng 
-- 用例描述 22：验证不存在的对象（带模式名的 `regclass` 和 `regtype`）
-- 预期失败：对象不存在
SELECT regclass('ng_catalog.pg_class');
SELECT regtype('ng_catalog.int4');