-- @testpoint: Regress, Function, Polymorphism
-- @owner: lijing3
-- 创建非多态的单参数聚合函数，预期成功
DROP FUNCTION IF EXISTS stfnp(int[]);
CREATE FUNCTION stfnp(int[]) RETURNS int[] AS
'select $1' LANGUAGE SQL;