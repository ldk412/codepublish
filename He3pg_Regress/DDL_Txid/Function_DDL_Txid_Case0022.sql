-- @testpoint: Regress, Function, DDL_Txid
-- @owner: chaiziqi

-- 测试用例22：测试txid_snapshot数据类型输入，包含负值，预期失败
-- select '1:10:-1'::txid_snapshot; -- 预期失败：xip列表中的值不能为负
-- select '-1:10:1'::txid_snapshot; -- 预期失败：xmin不能为负

