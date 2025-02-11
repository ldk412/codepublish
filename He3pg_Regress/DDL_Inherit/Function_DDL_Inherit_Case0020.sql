-- @testpoint: Regress, Function, DDL_Inherit
-- @owner: lijing3 
--20：验证继承表的非继承约束（排除约束）
DROP TABLE if exists test_ex_constraints_inh;
DROP TABLE if exists test_ex_constraints;
CREATE TABLE test_ex_constraints (
    c circle,
    EXCLUDE USING gist (c WITH &&)
);
CREATE TABLE test_ex_constraints_inh () INHERITS (test_ex_constraints);
\d+ test_ex_constraints
ALTER TABLE test_ex_constraints DROP CONSTRAINT test_ex_constraints_c_excl;
\d+ test_ex_constraints
\d+ test_ex_constraints_inh
DROP TABLE test_ex_constraints_inh;
DROP TABLE test_ex_constraints;