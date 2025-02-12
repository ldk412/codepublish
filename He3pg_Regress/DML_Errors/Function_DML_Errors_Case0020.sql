-- @testpoint: Regress, Function, DML_Errors
-- @owner: huangwei
-- 测试重命名列到系统保留列名，预期成功
drop table if exists emp;
create table emp(salary int);
ALTER TABLE emp RENAME COLUMN salary TO oid;
drop table emp;