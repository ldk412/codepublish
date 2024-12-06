

-- @testpoint: 建立显式的二进制强转关系，隐含调用，赋值模式合理报错


--step1:二进制强转关系;expect:建立成功
drop cast if exists (abstime as reltime) cascade;
create cast (abstime as reltime) without function;

--step2:建行存表;expect:建表成功
drop table if exists t_create_cast_0051 cascade;
create table t_create_cast_0051(i reltime);

--step3:插入数据;expect:插入数据成功
insert into t_create_cast_0051 values(cast(abstime '2022-05-13 16:05:05+08' as reltime));

--step4:非赋值模式隐含调用  expect:查询不到对应数据
select * from t_create_cast_0051 where i = (abstime '2022-05-13 16:05:05+08');

--step4:insert into赋值模式隐含调用;expect:合理报错
insert into t_create_cast_0051 values(abstime '2022-05-13 16:05:05+08');

--step5:update赋值模式隐含调用;expect:合理报错
update t_create_cast_0051 set i = (abstime '2022-05-16 16:05:05+08') where i = '52 years 4 mons 12 days 08:05:05';

--step6:清理环境;expect:清理成功
drop cast if exists (abstime as reltime) cascade;
drop table if exists t_create_cast_0051;
