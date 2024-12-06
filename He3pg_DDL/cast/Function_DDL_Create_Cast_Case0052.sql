

-- @testpoint: 建立显式的二进制强转关系，显式调用，调用成功

--step1:二进制强转关系;expect:建立成功
drop cast if exists (abstime as reltime) cascade;
create cast (abstime as reltime) without function;

--step2:建行存表;expect:建表成功
drop table if exists t_create_cast_0052 cascade;
create table t_create_cast_0052(i reltime);

--step3:插入数据显式调用;expect:插入数据成功
insert into t_create_cast_0052 values(cast(abstime '2022-05-13 16:05:05+08' as reltime));

--step4:查询数据显式调用;expect:查询到相应数据
select * from t_create_cast_0052 where i = cast(abstime '2022-05-13 16:05:05+08' as reltime);

--step5:修改数据显式调用;expect:修改数据成功
update t_create_cast_0052 set i = cast((abstime '2022-05-18 16:05:05+08') as reltime)
where i = '52 years 4 mons 12 days 08:05:05';

--step6:清理环境;expect:清理成功
drop cast if exists (abstime as reltime) cascade;
drop table if exists t_create_cast_0052;
