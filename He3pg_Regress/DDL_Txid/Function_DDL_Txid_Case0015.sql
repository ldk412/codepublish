-- @testpoint: Regress, Function, DDL_Txid
-- @owner: chaiziqi

-- 测试用例15：测试txid_snapshot数据类型输入，边界值测试，预期失败
-- select '1:2:2'::txid_snapshot; -- 预期失败：xip列表中的值不能等于xmax

