-- @testpoint: select嵌套测试，最内层数据为浮点数
-- @owner: yuchen

--step1:创建表样;expect:成功
drop table if exists t_select_0054;
create table t_select_0054(f1 int4);

--step2:表样内数据为空时执行select嵌套测试，select的数据类型为整数以及浮点类型;expect:select结果为空
select (select q from (select 1,2,3 where f1>0 union all select 4,5,6 where f1<=0) q) from t_select_0054;
select (select q from (select 1,2,3 where f1>0 union all select 4,5,6.0 where f1<=0) q) from t_select_0054;

--step3:在表样内插入数据;expect:成功
insert into t_select_0054(f1) values(' 0 ');
insert into t_select_0054(f1) values('123456 ');

--step4:表样内数据不为空时执行select嵌套测试，select的数据类型为整数以及浮点类型;expect:select结果不为空且能正常查询到数据
select * from t_select_0054;
select (select q from (select 1,2,3 where f1>0 union all select 4,5,6 where f1<=0) q) from t_select_0054;
select (select q from (select 1,2,3 where f1>0 union all select 4,5,6.0 where f1<=0) q) from t_select_0054;

--step5:清理环境;expect:成功
drop table if exists t_select_0054;
