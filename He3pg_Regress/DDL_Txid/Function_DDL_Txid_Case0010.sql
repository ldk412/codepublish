-- @testpoint: Regress, Function, DDL_Txid
-- @owner: chaiziqi

-- 测试用例10：测试64位溢出情况，预期成功
SELECT txid_snapshot '1:9223372036854775807:3';

