-- @testpoint: Regress, Function, DDL_Inherit
-- @owner: lijing3 
--19：验证继承表的非继承约束（唯一约束）
DROP TABLE if exists test_constraints_inh;
DROP TABLE if exists test_constraints;
CREATE TABLE test_constraints (id int, val1 varchar, val2 int, UNIQUE(val1, val2));
CREATE TABLE test_constraints_inh () INHERITS (test_constraints);
\d+ test_constraints
ALTER TABLE ONLY test_constraints DROP CONSTRAINT test_constraints_val1_val2_key;
\d+ test_constraints
\d+ test_constraints_inh
DROP TABLE test_constraints_inh;
DROP TABLE test_constraints;