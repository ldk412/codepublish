-- @testpoint: Regress, Function, Polymorphism
-- @owner: lijing3 
-- 创建单参数的聚合函数，预期成功
DROP FUNCTION IF EXISTS stfp(anyarray);
CREATE FUNCTION stfp(anyarray) RETURNS anyarray AS
'select $1' LANGUAGE SQL;