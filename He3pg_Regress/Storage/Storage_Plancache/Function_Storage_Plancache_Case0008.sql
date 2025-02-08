-- @testpoint: Regress, Function, Storage_Plancache
-- @owner: zhongshikang
-- 调用函数，测试不同参数
SELECT cache_test(2);
-- 预期：成功执行，返回结果
-- 结果：
--  cache_test
-- ------------
--           38
-- (1 row)
SELECT cache_test(3);
-- 预期：成功执行，返回结果
-- 结果：
--  cache_test
-- ------------
--           39
-- (1 row)