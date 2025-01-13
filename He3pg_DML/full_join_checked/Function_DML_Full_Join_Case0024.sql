-- @owner: opentestcase005
-- @date: 2020/11/13
-- @testpoint: 两张表使用CROSS JOIN查询,使用on条件连接,合理报错
-- @modified by opentestcase036 2022/09/27 报错信息变更同步修改用例格式

--step1:创建表样;expect:成功
drop table if exists t_full_join_0024_01;
create table t_full_join_0024_01(personcode int,personname varchar(20),addresscode int);

--step2:插入数据;expect:成功
insert into t_full_join_0024_01 values(1,'小赵',1);
insert into t_full_join_0024_01 values(2,'小钱',2);
insert into t_full_join_0024_01 values(3,'赵四',3);
insert into t_full_join_0024_01 values(4,'孙晔',4);
insert into t_full_join_0024_01 values(5,'周瑜',6);

--step3:创建表样;expect:成功
drop table if exists t_full_join_0024_02;
create table t_full_join_0024_02(addresscode int,addressname varchar(20));

--step4:插入数据;expect:成功
insert into t_full_join_0024_02 values(1,'北京');
insert into t_full_join_0024_02 values(2,'上海');
insert into t_full_join_0024_02 values(3,'广州');
insert into t_full_join_0024_02 values(4,'深圳');
insert into t_full_join_0024_02 values(5,'上海');

--step5:表1和表2使用CROSS JOIN查询,有条件连接;expect:合理报错
select * from t_full_join_0024_01 per cross join t_full_join_0024_02 ad on per.addresscode = ad.addresscode order by personcode;

--step6:清理环境;expect:成功
drop table if exists t_full_join_0024_01;
drop table if exists t_full_join_0024_02;