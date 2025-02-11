-- @testpoint: Regress, Function, DDL_Tstypes
-- @owner: chaiziqi

-- 测试用例10：tsquery简单连接操作，预期成功
SELECT numnode( 'new'::tsquery );
SELECT numnode( 'new & york'::tsquery );
SELECT numnode( 'new & york | qwery'::tsquery );
