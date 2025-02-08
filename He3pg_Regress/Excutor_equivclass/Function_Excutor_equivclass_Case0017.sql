-- @testpoint: Regress, Function, Excutor_equivclass
-- @owner: jikang 
-- 预期结果：执行成功
CREATE FUNCTION int8alias1eq(int8, int8alias1) RETURNS bool
  STRICT IMMUTABLE LANGUAGE INTERNAL AS 'int8eq';

CREATE OPERATOR = (
    PROCEDURE = int8alias1eq,
    LEFTARG = int8, RIGHTARG = int8alias1,
    RESTRICT = eqsel, JOIN = eqjoinsel,
    MERGES
);