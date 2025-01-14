-- @owner: zou_jialiang050
-- @date: 2024-08-06
-- @testpoint: 枚举类型列删

--step1:建表; expect:成功
drop type if exists color cascade;
create type color as enum('red', 'green');
drop table if exists student;
create table student (
id int,
name varchar(100),
gender color,
primary key(id)
);
insert into student(id, name,gender) values(1, 'bill','red');
select * from student;

--step2:基于student表创建一个备份表，并查询备份表，数据返回正常;expect:成功
drop table if exists student_bak;
create table student_bak as select * from student;
select * from student_bak;

--step3:删除源表的枚举类型列;expect:成功
alter table student drop column gender;

--step4:查询备份表;expect:成功
select * from student_bak;

--step5:清理环境;expect:成功
drop table if exists student_bak;
drop table if exists student;
drop type if exists color cascade;