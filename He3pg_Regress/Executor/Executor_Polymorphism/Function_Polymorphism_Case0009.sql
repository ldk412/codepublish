-- @testpoint: Regress, Function, Polymorphism
-- @owner: lijing3 
-- 创建仅第二个参数多态的聚合函数，预期成功
DROP FUNCTION IF EXISTS tf2p(int[], anyelement);
CREATE FUNCTION tf2p(int[], anyelement) RETURNS int[] AS
'select $1' LANGUAGE SQL;