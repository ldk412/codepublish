-- @testpoint: Regress, Function, DDL_tsearch
-- @owner: chaiziqi

-- 测试用例12：测试词法化函数ts_token_type 函数，预期成功
SELECT * FROM ts_token_type('default');

