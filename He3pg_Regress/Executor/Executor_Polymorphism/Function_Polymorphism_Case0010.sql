-- @testpoint: Regress, Function, Polymorphism
-- @owner: lijing3 
-- 创建多参数的多态函数，预期成功
DROP FUNCTION IF EXISTS sum3(anyelement, anyelement, anyelement);
CREATE FUNCTION sum3(anyelement, anyelement, anyelement) RETURNS anyelement AS
'select $1 + $2 + $3' LANGUAGE SQL STRICT;