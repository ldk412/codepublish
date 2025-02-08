-- @testpoint: Regress, Function, Polymorphism
-- @owner: lijing3 
-- 创建仅第一个参数多态的聚合函数，预期成功
DROP FUNCTION IF EXISTS tf1p(anyarray, int);
CREATE FUNCTION tf1p(anyarray, int) RETURNS anyarray AS
'select $1' LANGUAGE SQL;