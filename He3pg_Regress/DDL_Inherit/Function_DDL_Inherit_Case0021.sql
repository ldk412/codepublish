-- @testpoint: Regress, Function, DDL_Inherit
-- @owner: lijing3 
--21：验证继承表的非继承约束（外键约束）
DROP TABLE if exists test_foreign_constraints_inh;
DROP TABLE if exists test_foreign_constraints;
DROP TABLE if exists test_primary_constraints;
CREATE TABLE test_primary_constraints(id int PRIMARY KEY);
CREATE TABLE test_foreign_constraints(id1 int REFERENCES test_primary_constraints(id));
CREATE TABLE test_foreign_constraints_inh () INHERITS (test_foreign_constraints);
\d+ test_primary_constraints
\d+ test_foreign_constraints
ALTER TABLE test_foreign_constraints DROP CONSTRAINT test_foreign_constraints_id1_fkey;
\d+ test_foreign_constraints
\d+ test_foreign_constraints_inh
DROP TABLE test_foreign_constraints_inh;
DROP TABLE test_foreign_constraints;
DROP TABLE test_primary_constraints;