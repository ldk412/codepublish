-- @testpoint: Regress, Function, Excutor_equivclass
-- @owner: jikang 
-- 预期结果：执行成功
CREATE FUNCTION int8alias2in(cstring) RETURNS int8alias2
  STRICT IMMUTABLE LANGUAGE INTERNAL AS 'int8in';