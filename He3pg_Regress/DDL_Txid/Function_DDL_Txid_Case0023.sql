-- @testpoint: Regress, Function, DDL_Txid
-- @owner: chaiziqi

-- 测试用例23：测试txid_snapshot数据类型输入，包含非整数值，预期失败
-- select '1.5:10:1'::txid_snapshot; -- 预期失败：xmin必须是整数
-- select '1:10.5:1'::txid_snapshot; -- 预期失败：xmax必须是整数
-- select '1:10:1.5'::txid_snapshot; -- 预期失败：xip列表中的值必须是整数

