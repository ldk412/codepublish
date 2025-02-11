-- @testpoint: Regress, Function, DDL_Inet
-- @owner: zhangwenlin 
--17：测试 INET 运算符的溢出错误
-- 预期：失败（溢出错误）
SELECT '127.0.0.1'::inet + 10000000000;