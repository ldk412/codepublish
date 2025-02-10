-- @testpoint: Regress, Function, FileCache_Hs_Standby_Functions
-- @owner: zhongshikang 
-- 执行 txid_current() 函数，预期成功
select txid_current();
-- 预期结果：
--  txid_current
--  -------------
--  <some_value>
--  (1 row)