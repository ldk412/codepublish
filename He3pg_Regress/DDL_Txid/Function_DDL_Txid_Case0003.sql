-- @testpoint: Regress, Function, DDL_Txid
-- @owner: chaiziqi

-- 测试用例3：创建临时表并插入数据，预期成功
-- 清理测试数据
DROP TABLE IF EXISTS snapshot_test;
create temp table snapshot_test (
	nr	integer,
	snap	txid_snapshot
);

insert into snapshot_test values (1, '12:13:');
insert into snapshot_test values (2, '12:20:13,15,18');
insert into snapshot_test values (3, '100001:100009:100005,100007,100008');
insert into snapshot_test values (4, '100:150:101,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,117,118,119,120,121,122,123,124,125,126,127,128,129,130,131');

