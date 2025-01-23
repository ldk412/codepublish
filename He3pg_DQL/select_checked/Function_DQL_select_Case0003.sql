
-- @testpoint: DQL语法，覆盖英文
-- @owner: yuchen

drop table if exists test_text;
create table test_text(id int,t_text text);

--expect:成功
insert into test_text values(1,'qwertyuioplmnb');
insert into test_text values(2,'asdfghjkl');
insert into test_text values(3,'zxcvb');
insert into test_text values(4,'hello');

--expect:成功
select * from test_text where t_text='qwertyuioplmnb';
select * from test_text where t_text='asdfghjkl';
select * from test_text where t_text='zxcvb';
select * from test_text where t_text='hello';

drop table test_text;
