-- @testpoint: Regress, Function, DDL_rowtypes
-- @owner:jiamin
-- 测试行比较语义，预期失败
select ROW('ABC','DEF') ~~ ROW('DEF','ABC') as fail;
-- ERROR: could not determine interpretation of row comparison operator ~~
-- 建议：Row comparison operators must be associated with btree operator families.