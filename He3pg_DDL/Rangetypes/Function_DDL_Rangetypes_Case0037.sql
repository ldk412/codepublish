-- @testpoint: Regress, Function, DDL_Rangetypes
-- @owner: liangjingwen 
-- 测试范围类型操作符
SELECT * FROM numrange_test WHERE nr @> numrange(1.0,10000.1);
-- 结果：
--  nr  
-- -----
--  (,)