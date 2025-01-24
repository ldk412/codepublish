-- @testpoint: group by�������������ɹ�
-- @owner: fanfada

set compatible_mode to oracle;
show compatible_mode;

drop table if exists test;
create table test(id int primary key,name varchar(20),num int);

insert into test values(1,'a',1);

insert into test values(2,'b',2);

insert into test values(3,'b',2);

insert into test values(4,'b',1);

select num,count(*) from test group by num;

drop table test;
set compatible_mode to pg;
