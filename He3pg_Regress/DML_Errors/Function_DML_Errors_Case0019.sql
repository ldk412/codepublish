-- @testpoint: Regress, Function, DML_Errors
-- @owner: huangwei
-- 测试重命名列到已存在的列名，预期失败：column "manager" of relation "emp" already exists
drop table if exists emp;
create table emp(salary int, manager int);

ALTER TABLE emp RENAME COLUMN salary TO manager;

drop table emp;