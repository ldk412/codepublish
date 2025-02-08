-- @testpoint: Regress, Function, Excutor_equivclass
-- @owner: jikang 
-- 预期结果：执行成功
CREATE TYPE int8alias1 (
    INPUT = int8alias1in,
    OUTPUT = int8alias1out,
    LIKE = int8
);