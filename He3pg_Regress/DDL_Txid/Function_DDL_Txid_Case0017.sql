-- @testpoint: Regress, Function, DDL_Txid
-- @owner: chaiziqi

-- 测试用例17：测试txid_snapshot数据类型输入，xmin不能等于xmax，预期成功
select '1:1:'::txid_snapshot;

