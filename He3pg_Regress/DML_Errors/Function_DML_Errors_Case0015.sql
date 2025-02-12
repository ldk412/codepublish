-- @testpoint: Regress, Function, DML_Errors
-- @owner: huangwei
-- 测试重命名表到已存在的表名，预期失败：relation "aggtest" already exists
drop table if exists aggtest;
drop table if exists stud_emp;

create table aggtest(id int);
create table stud_emp(id int);
ALTER TABLE stud_emp RENAME TO aggtest;

drop table aggtest;
drop table stud_emp;
