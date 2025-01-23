
-- @testpoint: DQL语法，结合中文
-- @owner: yuchen

drop table if exists test_text;
create table test_text(id int,t_text text);

--expect:成功
insert into test_text values(1,'你好');
insert into test_text values(2,'我是');
insert into test_text values(3,'中国人');
insert into test_text values(4,'我爱中国');

--expect:成功
select * from test_text where t_text='我是';
select * from test_text where t_text='中国人';
select * from test_text where t_text='我爱中国';

drop table test_text;
