

-- @testpoint: 建立assignment下的二进制强转关系，非赋值模式隐含调用，查询不到对应的数据

--step1:二进制强转关系;expect:建立成功
drop cast if exists (abstime as reltime) cascade;
create cast (abstime as reltime) without function as assignment;

--step2:建行存表;expect:建表成功
drop table if exists t_create_cast_0049 cascade;
create table t_create_cast_0049(i reltime);

--step3:隐含调用插入数据;expect:插入数据成功
insert into t_create_cast_0049 values(abstime '2022-05-13 16:05:05+08');

--step4:非赋值模式隐含调用;expect:查询不到对应数据
select * from t_create_cast_0049 where i = (abstime '2022-05-13 16:05:05+08');

--step5:清理环境;expect:清理成功
drop cast if exists (abstime as reltime) cascade;
drop table if exists t_create_cast_0049;
