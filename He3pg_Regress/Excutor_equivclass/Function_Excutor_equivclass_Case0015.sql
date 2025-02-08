-- @testpoint: Regress, Function, Excutor_equivclass
-- @owner: jikang 
-- 预期结果：执行成功
CREATE FUNCTION int8alias2eq(int8alias2, int8alias2) RETURNS bool
  STRICT IMMUTABLE LANGUAGE INTERNAL AS 'int8eq';

CREATE OPERATOR = (
    PROCEDURE = int8alias2eq,
    LEFTARG = int8alias2, RIGHTARG = int8alias2,
    COMMUTATOR = =,
    RESTRICT = eqsel, JOIN = eqjoinsel,
    MERGES
);