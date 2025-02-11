-- @testpoint: Regress, Function, DDL_Txid
-- @owner: chaiziqi

-- 测试用例14：测试txid_snapshot数据类型输入，边界值测试，预期成功
select '1:2:'::txid_snapshot;
select '1:2:1'::txid_snapshot;

