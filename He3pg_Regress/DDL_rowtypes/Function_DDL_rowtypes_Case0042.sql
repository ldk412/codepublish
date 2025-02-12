-- @testpoint: Regress, Function, DDL_rowtypes
-- @owner:jiamin
-- 测试行比较语义，成功
select ROW('ABC','DEF') ~>=~ ROW('DEF','ABC') as false;