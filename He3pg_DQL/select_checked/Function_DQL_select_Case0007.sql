
-- @testpoint: DQL语法，与between and结合

drop table if exists test_text;
create table test_text(id int,t_text text);
insert into test_text values(1,'abcd');
insert into test_text values(2,'abcde');
insert into test_text values(3,'bcdefg');
insert into test_text values(4,'中国abc');

select * from test_text where t_text between 'a' and 'b' order by 1;

drop table test_text;