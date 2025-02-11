-- @testpoint: Regress, Function, DML_Errors
-- @owner: huangwei
-- 测试重命名表到自身，预期失败：relation "stud_emp" already exists
drop table if exists stud_emp;
create table stud_emp(id int);
ALTER TABLE stud_emp RENAME TO stud_emp;
drop table stud_emp;