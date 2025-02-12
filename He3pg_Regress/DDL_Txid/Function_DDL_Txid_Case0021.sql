-- @testpoint: Regress, Function, DDL_Txid
-- @owner: chaiziqi

-- 测试用例21：测试txid_snapshot数据类型输入，包含重复xip值，预期失败
-- select '1:10:1,2,3,10'::txid_snapshot; -- 预期失败：xip列表中的值不能等于xmax

