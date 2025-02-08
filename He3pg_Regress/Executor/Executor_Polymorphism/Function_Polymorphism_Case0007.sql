-- @testpoint: Regress, Function, Polymorphism
-- @owner: lijing3 
-- 创建双参数的非多态聚合函数，预期成功
DROP FUNCTION IF EXISTS tfnp(int[], int);
CREATE FUNCTION tfnp(int[], int) RETURNS int[] AS
'select $1 || $2' LANGUAGE SQL;