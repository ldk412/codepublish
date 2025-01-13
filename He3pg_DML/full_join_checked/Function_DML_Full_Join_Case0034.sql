-- @owner: opentestcase005
-- @date: 2022/11/20
-- @testpoint: 同一张表使用full join查询，与CASE when ..then结合，条件为条件为in，合理报错
--step1:建表;expect:成功
drop table if exists t_join0034;
create table t_join0034
(t_join0034_id integer,
 cust_first_name  varchar(20) not null,
 cust_last_name   varchar(20) not null,
 credit_limit integer
);
--step2:插入数据;expect:成功
insert into t_join0034 values (1, 'li', 'adjani', 100);
insert into t_join0034 values (2, 'li', 'alexander', 2000);
insert into t_join0034 values (3, 'li', 'altman', 5000);
--step3:查询，;expect:合理报错
select * from t_join0034 t1 full join t_join0034 t2 on
case t1.credit_limit
when 100 then 'low'
when 5000 then 'high'
when 2000 then 'medium'
end between 123 and 456;
--step4:删表;expect:成功
drop table if exists t_join0034;