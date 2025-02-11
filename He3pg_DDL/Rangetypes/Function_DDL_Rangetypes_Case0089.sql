-- @testpoint: Regress, Function, DDL_Rangetypes
-- @owner: liangjingwen 
-- 测试范围类型操作符
set enable_nestloop=f;
set enable_hashjoin=t;
set enable_mergejoin=f;
select * from numrange_test natural join numrange_test2 order by nr;
-- 结果：
--    nr     
-- -----------
--  empty
--  (,5)
--  [1.1,2.2)
--  [1.1,2.2)