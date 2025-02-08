-- @testpoint: Regress, Function, Polymorphism
-- @owner: lijing3 
-- 创建非多态的最终函数，预期成功
DROP FUNCTION IF EXISTS ffnp(int[]);
CREATE FUNCTION ffnp(int[]) RETURNS int[] AS
'select $1' LANGUAGE SQL;
