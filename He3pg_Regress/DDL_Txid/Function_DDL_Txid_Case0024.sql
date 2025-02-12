-- @testpoint: Regress, Function, DDL_Txid
-- @owner: chaiziqi

-- 测试用例24：测试txid_snapshot数据类型输入，包含非数字字符，预期失败
-- select 'a:10:1'::txid_snapshot; -- 预期失败：xmin必须是数字
-- select '1:b:1'::txid_snapshot; -- 预期失败：xmax必须是数字
-- select '1:10:c'::txid_snapshot; -- 预期失败：xip列表中的值必须是数字

