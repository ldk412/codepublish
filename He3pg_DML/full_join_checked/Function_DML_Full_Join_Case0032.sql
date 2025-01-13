-- @owner: opentestcase002
-- @date: 2020-06-17
-- @testpoint: 同一张表使用full join查询，与case when ..then结合，条件为between and
-- @modifier: opentestcase005
-- @modify at: 2020-11-13
-- @modified by opentestcase036 at 2022-08-29:研发代码变更，修改用例期望结果，同步修改sql用例格式

--step1:创建表样;expect:成功
drop table if exists t_fulljoin_0032;
create table t_fulljoin_0032
(customer_id integer,
 cust_first_name  varchar(20) not null,
 cust_last_name   varchar(20) not null,
 credit_limit integer
);

--step2:在表样中插入数据;expect:成功
insert into t_fulljoin_0032 values (1, 'li', 'adjani', 100);
insert into t_fulljoin_0032 values (2, 'li', 'alexander', 2000);
insert into t_fulljoin_0032 values (3, 'li', 'altman', 5000);

--step3:同一张表使用full join查询，与case when ..then结合，条件为between and;expect:成功
select * from t_fulljoin_0032 t1 full join t_fulljoin_0032 t2 on
case t2.credit_limit
when 100 then 'low'
when 5000 then 'high'
when 2000 then 'medium'
end between 'high' and 'high'
join t_fulljoin_0032 t3 on
case t3.credit_limit
when 100 then 'low'
when 5000 then 'high'
when 2000 then 'medium'
end between 'high' and 'high' order by 1,2,3,4;

--step4:清理环境;expect:成功
drop table if exists t_fulljoin_0032;