-- @testpoint: Regress, Function, DDL_Txid
-- @owner: chaiziqi

-- 测试用例1：测试txid_snapshot数据类型输入，预期成功
select '12:13:'::txid_snapshot;
select '12:18:14,16'::txid_snapshot;
select '12:16:14,14'::txid_snapshot;

