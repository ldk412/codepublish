-- @testpoint: Regress, Function, DDL_rowtypes
-- @owner:jiamin
-- 测试行比较语义，成功
select ROW(11,'ABC') > ROW(11,'DEF') as false;