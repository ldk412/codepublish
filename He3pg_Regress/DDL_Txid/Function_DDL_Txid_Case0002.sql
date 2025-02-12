-- @testpoint: Regress, Function, DDL_Txid
-- @owner: chaiziqi

-- 测试用例2：测试txid_snapshot数据类型输入，预期失败
-- select '31:12:'::txid_snapshot; -- 预期失败：xmin不能大于xmax
-- select '0:1:'::txid_snapshot; -- 预期失败：xmin不能为0
-- select '12:13:0'::txid_snapshot; -- 预期失败：xip列表中的值不能为0
-- select '12:16:14,13'::txid_snapshot; -- 预期失败：xip列表中的值不能小于xmin

