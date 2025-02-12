-- @testpoint: Regress, Function, DDL_Txid
-- @owner: chaiziqi

-- 测试用例16：测试txid_snapshot数据类型输入，空xip列表，预期成功
select '1:2:'::txid_snapshot;

