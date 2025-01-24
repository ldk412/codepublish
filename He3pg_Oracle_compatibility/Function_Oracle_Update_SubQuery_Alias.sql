-- @testpoint: ����Ӳ�ѯ�ͱ��������У��ɹ�
-- @owner: fanfada

set compatible_mode to oracle;
show compatible_mode;
drop table if exists alias_test;
create table alias_test(id int, flg char(10));

insert into alias_test values(1, '2'), (3, '4'), (5, '6');

select * from alias_test;

update alias_test as a set a.id = 
(
   select b.id from alias_test b where b.flg = '4'
);

select * from alias_test;

drop table alias_test;
set compatible_mode to pg;
