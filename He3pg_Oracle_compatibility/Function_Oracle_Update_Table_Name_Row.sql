-- @testpoint: ʹ�ñ��������У��ɹ�
-- @owner: fanfada

set compatible_mode to oracle;
show compatible_mode;
drop table if exists alias_test;
create table alias_test(id int, flg char(10));

insert into alias_test values(1, '2'), (3, '4'), (5, '6');

select * from alias_test;


update alias_test set alias_test.id = 55 where alias_test.id = 5;

select * from alias_test;
set compatible_mode to pg;
