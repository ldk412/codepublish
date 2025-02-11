-- @testpoint: Regress, Function, DDL_Txid
-- @owner: chaiziqi

-- 测试用例7：测试当前事务ID与txid_snapshot的关系，预期成功
select txid_current() >= txid_snapshot_xmin(txid_current_snapshot());

