
-- @testpoint: sql语句中同时出现窗口函数和子查询,sql执行成功
-- @owner: yuchen

--step01:创建表;expect:成功
drop table if exists t_dml_select_0001;
create table t_dml_select_0001( t_price numeric(5,2),t_data varchar(50));

--step02:插入数据;expect:成功
insert into t_dml_select_0001 values('1.0',1);

--step03:执行带有窗口函数和子查询的sql;expect:成功
select
first_value(avg(alias7.alias4)) over (
order by
1) alias12,
length(alias7.alias5) alias14
from
(
select
t_dml_select_0001.t_price alias4,
cast(t_dml_select_0001.t_data as varchar(100))as alias5
from
t_dml_select_0001 )alias7
group by
alias7.alias5;

--step04:清理环境;expect:成功
drop table t_dml_select_0001 cascade;
