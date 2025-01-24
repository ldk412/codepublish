-- @testpoint: ʹ�ñ��������У�������
-- @owner: fanfada

set compatible_mode to oracle;
show compatible_mode;

drop table if exists alias_test;

create table alias_test(id int, flg char(10));

insert into alias_test values(1, '2'), (3, '4'), (5, '6');

select * from alias_test;

update alias_test as a set a.id = 11 where a.id = 1;
select * from alias_test;

-- ������
update alias_test as a set alias_test.id = 33 where a.id = 3;
select * from alias_test;

-- ������
update alias_test as a set a.id = 33 where alias_test.id = 3;
select * from alias_test;

update alias_test a set a.id = 33 where a.id = 3;
select * from alias_test;

-- ������
update alias_test a set alias_test.id = 55 where a.id = 5;
select * from alias_test;

-- ������
update alias_test a set a.id = 55 where alias_test.id = 5;
select * from alias_test;

drop table alias_test;
set compatible_mode to pg;
