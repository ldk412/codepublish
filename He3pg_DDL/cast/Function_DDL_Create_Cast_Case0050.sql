

-- @testpoint: 建立implicit下的二进制强转关系，任意环境可隐含调用，查询数据成功

--step1:二进制强转关系;expect:建立成功
drop cast if exists (abstime as reltime) cascade;
create cast (abstime as reltime) without function as implicit;

--step2:建行存表;expect:建表成功
drop table if exists t_create_cast_0050 cascade;
create table t_create_cast_0050(i reltime);

--step3:隐含调用插入数据;expect:插入数据成功
insert into t_create_cast_0050 values(abstime '2022-05-13 16:05:05+08');

--step4:非赋值模式隐含调用;expect:查询数据成功
select * from t_create_cast_0050 where i = (abstime '2022-05-13 16:05:05+08');

--step4:清理环境;expect:清理成功
drop cast if exists (abstime as reltime) cascade;
drop table if exists t_create_cast_0050;
