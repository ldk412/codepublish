-- @testpoint: group byֻ����������������
-- @owner: fanfada

set compatible_mode to oracle;
show compatible_mode;

drop table if exists test;
create table test(id int primary key,name varchar(20));
insert into test values(1,'a');
insert into test values(2,'b');

-- ������
select name from test group by id;

-- ������
select id,name from test group by id;

select id,name from test group by id, name;

drop table test;
set compatible_mode to pg;
