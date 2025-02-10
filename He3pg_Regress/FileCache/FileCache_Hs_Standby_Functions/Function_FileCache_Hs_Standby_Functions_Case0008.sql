-- @testpoint: Regress, Function, FileCache_Hs_Standby_Functions
-- @owner: zhongshikang 
-- 执行 pg_cancel_backend() 函数，预期失败
select pg_cancel_backend(pg_backend_pid());
-- 预期失败：canceling statement due to user request
-- 错误：
--  ERROR:  canceling statement due to user request