-- @testpoint: Regress, Function, Excutor_equivclass
-- @owner: jikang 
-- 预期结果：执行成功
CREATE FUNCTION int8alias1out(int8alias1) RETURNS cstring
  STRICT IMMUTABLE LANGUAGE INTERNAL AS 'int8out';