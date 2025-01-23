
-- @owner yuchen
-- @testpoint: 引用别名语法错误，合理报错

--step1: 建表; expect: 成功
drop table if exists t_select_into_0086_1;
create table t_select_into_0086_1 (id int,c_clob varchar(10));
drop table if exists t_select_into_0086_2;
create table t_select_into_0086_2(num int,c_clob1 text);

--step2: 插入数据; expect: 成功
insert into t_select_into_0086_1 values(1,'a');
insert into t_select_into_0086_1 values(1,'b');
insert into t_select_into_0086_1 values(1,'c');
insert into t_select_into_0086_1 values(1,'d');
insert into t_select_into_0086_2 values(1,'h');
insert into t_select_into_0086_2 values(2,'G');
insert into t_select_into_0086_2 values(7,'b');
insert into t_select_into_0086_2 values(8,'a');

--step3: 创建函数; expect: 成功
create or replace function f_select_into_0086_1(integer, integer) returns integer
    as 'select $1 + $2;'
    language sql
    volatile
    returns null on null input;
/

--step4: 查询数据并将结果插入到表; expect: 失败
with temp_t (cl) as  (select c_clob from t_select_into_0086_1) select c1 as c into t_select_into_0086_3 from temp_t where c1='a';
select *,first_value(c_clob) over w2 as w into t_select_into_0086_4 from t_select_into_0086_1 where w = 'a' window w1 as (partition by id),w2 as (w1 order by c_clob);
select c1 as c b into t_select_into_0086_5 from t_select_into_0086_1;
select id c1,num c2 into t_select_into_0086_6 from t_select_into_0086_1 left outer join t_select_into_0086_2 on t_select_into_0086_1.c1= t_select_into_0086_2.c2;
select count(*) into t_select_into_0086_7 from t_select_into_0086_2 where num > (select num c1 from t_select_into_0086_2 where c_clob1 = 'h') group by c1;
select f_select_into_0086_1(1,1) as c into t_select_into_0086_8 where c > 1;
with s1 as (select * from t_select_into_0086_1) select * into t_select_into_0086_9 from temp_t s1(c1,c2);

--step5: 清理环境; expect: 成功
drop table if exists t_select_into_0086_1;
drop table if exists t_select_into_0086_2;
drop function if exists f_select_into_0086_1();