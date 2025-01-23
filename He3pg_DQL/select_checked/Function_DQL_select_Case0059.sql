
-- @testpoint: full join查询sql
-- @owner: yuchen

--step1:创建表;expect:成功
drop table if exists test, test2 cascade;
create table test(col int4 primary key ,w_col numeric(6,2));
create table test2(w_id int4 primary key,w_ytd numeric(6,2),w_zip bpchar(27));

--step2:插入数据;expect:成功
insert into test values (1212, 212.21);
insert into test values (1213, 212.21);
insert into test values (1214, 212.21);
insert into test2 values (1212, 212.21, 'a');
insert into test2 values (1213, 212.21, 'b');
insert into test2 values (1214, 212.21, 'c');

--step3:执行full join查询sql;expect:成功
select left(alias8.w_zip ,alias8.w_id) as alias10,true alias11,dense_rank() over(order by 1) alias12
from test alias7 full join test2 as alias8 on alias7.col=alias8.w_ytd group by alias7.col,alias7.w_col ,alias8.w_id;

--step4:删除表;expect:成功
drop table if exists test, test2 cascade;
