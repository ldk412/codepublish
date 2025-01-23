-- @owner: qumin20145
-- @date: 2020-06-15
-- @testpoint: DQL语法，覆盖长字符串
-- @owner: yuchen

drop table if exists test_text;
create table test_text(id int,t_text text);

--expect:成功
insert into test_text values(1,lpad('hello',8888,'hello'));
insert into test_text values(1,lpad('hello',88888,'hello'));
insert into test_text values(1,lpad('hello',888888,'hello'));

--expect:成功
select char_length(t_text) from test_text where id=1;

drop table test_text;
