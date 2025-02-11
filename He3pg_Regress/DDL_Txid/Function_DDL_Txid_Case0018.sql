-- @testpoint: Regress, Function, DDL_Txid
-- @owner: chaiziqi

-- 测试用例18：测试txid_snapshot数据类型输入，非常大的xip列表，预期成功
select '1:1000000:1,2,3,4,5,6,7,8,9,10'::txid_snapshot;

