-- @testpoint: Regress, Function, Excutor_equivclass
-- @owner: jikang 
-- 预期结果：执行成功
CREATE FUNCTION int8alias2out(int8alias2) RETURNS cstring
  STRICT IMMUTABLE LANGUAGE INTERNAL AS 'int8out';