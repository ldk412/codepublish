-- @testpoint: Regress, Function, DDL_Txid
-- @owner: chaiziqi

-- 测试用例13：测试未来事务ID的状态，预期失败
-- select txid_status(:inprogress + 10000); -- 预期失败：不能查询未来的事务ID状态

