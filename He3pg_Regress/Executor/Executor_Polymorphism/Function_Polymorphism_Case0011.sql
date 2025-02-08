-- @testpoint: Regress, Function, Polymorphism
-- @owner: lijing3 
-- 创建多态的最终函数，预期成功
DROP FUNCTION IF EXISTS ffp(anyarray);
CREATE FUNCTION ffp(anyarray) RETURNS anyarray AS
'select $1' LANGUAGE SQL;