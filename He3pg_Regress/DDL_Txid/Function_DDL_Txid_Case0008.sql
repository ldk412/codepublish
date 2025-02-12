-- @testpoint: Regress, Function, DDL_Txid
-- @owner: chaiziqi

-- 测试用例8：测试txid_visible_in_snapshot函数与当前事务ID的关系，预期成功
select txid_visible_in_snapshot(txid_current(), txid_current_snapshot());

