
-- @testpoint: DQL语法，结合order by后跟clob列
-- @owner: yuchen

drop table if exists test_text;
create table test_text(id int,t_text text);

--expect:成功
insert into test_text values(1,'abcdeee');
insert into test_text values(2,'abcd');
insert into test_text values(3,'abc');
insert into test_text values(4,'bcdefg');
insert into test_text values(5,'中国abc');
insert into test_text values(6,'abc中国');

--expect:成功
select * from test_text where t_text like 'abc%' order by t_text;

drop table test_text;
