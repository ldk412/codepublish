-- @testpoint: Regress, Function, UTILS_GUC
-- @owner: wuxiaofeng 
-- 用例描述 17：测试 RESET 参数
-- 预期：成功
SET datestyle = 'ISO, YMD';
SHOW datestyle;
RESET datestyle;
SHOW datestyle;