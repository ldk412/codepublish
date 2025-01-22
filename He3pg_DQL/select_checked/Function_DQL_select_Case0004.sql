
-- @testpoint: DQL语法，覆盖特殊字符

drop table if exists test_text;
create table test_text(id int,t_text text);
insert into test_text values(1,'~~');
insert into test_text values(2,'@@');
insert into test_text values(3,'￥%');
insert into test_text values(4,'&*&');

select * from test_text where t_text='~~';
select * from test_text where t_text='@@';
select * from test_text where t_text='￥%';
select * from test_text where t_text='&*&';

drop table test_text;