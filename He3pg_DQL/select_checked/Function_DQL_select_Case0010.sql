
-- @testpoint: DQL语法，与in结合
-- @owner: yuchen

drop table if exists test_text;
create table test_text(id int,t_text text);

--expect:成功
insert into test_text values(1,'abcd');
insert into test_text values(2,'abcde');
insert into test_text values(3,'bcdefg');
insert into test_text values(4,'中国abc');

--expect:成功
select * from test_text
         where t_text in('abcde','abc','bcd')
           and t_text is not null
           and t_text between 'a' and '中国a'
           and exists(select t_text from test_text where t_text between 'a' and '中国a' )
         order by 1;

drop table test_text;
