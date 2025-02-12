-- @testpoint: Regress, Function, DDL_rowtypes
-- @owner:jiamin
-- 测试行比较语义，成功
select ROW(1,2,3) <> ROW(1,NULL,4) as true;