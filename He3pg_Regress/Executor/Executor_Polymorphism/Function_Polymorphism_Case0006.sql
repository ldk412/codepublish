-- @testpoint: Regress, Function, Polymorphism
-- @owner: lijing3 
-- 创建双参数的多态聚合函数，预期成功
DROP FUNCTION IF EXISTS tfp(anyarray, anyelement);
CREATE FUNCTION tfp(anyarray, anyelement) RETURNS anyarray AS
'select $1 || $2' LANGUAGE SQL;