

-- @testpoint: 建立assignment下的二进制强转关系，update隐含调用

--step1:二进制强转关系;expect:建立成功
drop cast if exists (abstime as reltime) cascade;
create cast (abstime as reltime) without function as assignment;

--step2:建行存表;expect:建表成功
drop table if exists t_create_cast_0046 cascade;
create table t_create_cast_0046(i reltime);

--step3:隐含调用插入数据;expect:插入数据成功
insert into t_create_cast_0046 values(abstime '2022-05-13 16:05:05+08');
--修改前
select * from t_create_cast_0046;
update t_create_cast_0046 set i = (abstime '2022-04-13 16:05:05+08') where i = '52 years 4 mons 12 days 08:05:05';
--修改后
select * from t_create_cast_0046;

--step4:清理环境;expect:清理成功
drop cast if exists (abstime as reltime) cascade;
drop table if exists t_create_cast_0046;
