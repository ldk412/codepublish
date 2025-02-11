-- @testpoint: Regress, Function, DDL_Txid
-- @owner: chaiziqi

-- 测试用例6：测试txid_visible_in_snapshot函数，预期成功
select id, txid_visible_in_snapshot(id, snap)
from snapshot_test, generate_series(90, 160) id
where nr = 4;

