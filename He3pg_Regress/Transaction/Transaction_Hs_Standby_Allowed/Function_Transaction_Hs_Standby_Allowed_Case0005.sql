-- @testpoint: Regress, Function, Transaction_Hs_Standby_Allowed
-- @owner: zhongshikang
-- 创建序列 hsseq
CREATE SEQUENCE hsseq;
-- 直接访问序列 hsseq
SELECT is_called FROM hsseq;
-- 预期：成功查询，返回序列状态
-- 结果：
--  is_called
-- -----------
--  f
-- (1 row)