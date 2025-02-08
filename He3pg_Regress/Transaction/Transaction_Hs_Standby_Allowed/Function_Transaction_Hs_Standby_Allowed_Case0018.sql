-- @testpoint: Regress, Function, Transaction_Hs_Standby_Allowed
-- @owner: zhongshikang 
-- 使用准备计划
PREPARE hsp AS SELECT count(*) FROM hs1;
PREPARE hsp_noexec (integer) AS INSERT INTO hs1 VALUES ($1);
EXECUTE hsp;
-- 预期：成功执行准备计划
-- 结果：
--  count
-- -------
--      1
-- (1 row)
DEALLOCATE hsp;