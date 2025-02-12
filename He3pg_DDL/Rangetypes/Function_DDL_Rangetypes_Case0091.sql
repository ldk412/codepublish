-- @testpoint: Regress, Function, DDL_Rangetypes
-- @owner: liangjingwen 
-- 清理测试数据
set enable_nestloop to default;
set enable_hashjoin to default;
set enable_mergejoin to default;
DROP TABLE numrange_test2;