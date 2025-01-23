-- @testpoint: 建立assignment下的二进制强转关系，insert into隐含调用
-- @owner: fanfada

--step1:二进制强转关系;expect:建立成功
drop cast if exists (abstime as reltime) cascade;
create cast (abstime as reltime) without function as assignment;

--step2:建行存表;expect:建表成功
drop table if exists t_create_cast_0045 cascade;
create table t_create_cast_0045
(
    i reltime
);

--step3:隐含调用插入数据;expect:插入数据成功
insert into t_create_cast_0045
values (abstime '2022-05-13 16:05:05+08');
select *
from t_create_cast_0045;

--step4:清理环境;expect:清理成功
drop cast if exists (abstime as reltime) cascade;
drop table if exists t_create_cast_0045;
