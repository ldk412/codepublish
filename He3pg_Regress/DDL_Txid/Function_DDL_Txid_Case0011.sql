-- @testpoint: Regress, Function, DDL_Txid
-- @owner: chaiziqi

-- 测试用例11：测试txid_current_if_assigned函数，预期成功
BEGIN;
SELECT txid_current_if_assigned() IS NULL;
-- SELECT txid_current() \gset
-- SELECT txid_current_if_assigned() IS NOT DISTINCT FROM BIGINT :'txid_current';
COMMIT;

