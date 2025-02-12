-- @testpoint: Regress, Function, DDL_Txid
-- @owner: chaiziqi

-- 测试用例4：查询txid_snapshot相关函数，预期成功
select snap from snapshot_test order by nr;

select  txid_snapshot_xmin(snap),
	txid_snapshot_xmax(snap),
	txid_snapshot_xip(snap) from snapshot_test order by nr;

