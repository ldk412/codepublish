-- @testpoint: Regress, Function, DDL_Txid
-- @owner: chaiziqi

-- 测试用例25：测试txid_snapshot数据类型输入，包含空格，预期失败
-- select '1 :10:1'::txid_snapshot; -- 预期失败：格式错误
-- select '1: 10 :1'::txid_snapshot; -- 预期失败：格式错误
-- select '1:10:1 '::txid_snapshot; -- 预期失败：格式错误