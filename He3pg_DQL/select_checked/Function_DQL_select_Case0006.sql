
-- @testpoint: DQL语法，与like结合
-- @owner: yuchen

drop table if exists test_text;
create table test_text(id int,t_text text);

--expect:成功
insert into test_text values(1,'abcd');
insert into test_text values(2,'abcde');
insert into test_text values(3,'abcdefg');
insert into test_text values(4,'sdfgfhjj');

--expect:成功
select * from test_text where t_text like 'abc%' order by 1;

drop table test_text;
