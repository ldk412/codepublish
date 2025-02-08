-- @testpoint: Regress, Function, Excutor_equivclass
-- @owner: jikang 
-- 预期结果：执行成功
CREATE TYPE int8alias2 (
    INPUT = int8alias2in,
    OUTPUT = int8alias2out,
    LIKE = int8
);