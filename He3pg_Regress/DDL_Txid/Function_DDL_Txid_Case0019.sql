-- @testpoint: Regress, Function, DDL_Txid
-- @owner: chaiziqi

-- 测试用例19：测试txid_snapshot数据类型输入，非常大的xip列表，预期失败
-- select '1:1000000:1000001'::txid_snapshot; -- 预期失败：xip列表中的值不能大于xmax

