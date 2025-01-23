-- @testpoint: 建立显式的i/o转换关系，显式调用成功
-- @owner: fanfada

--step1:建立显式的i/o转换关系;expect:创建成功
drop cast if exists (text as time with time zone) cascade;
create cast (text as time with time zone) with inout;

--step2:建立列存表;expect:建表成功
drop table if exists t_create_cast_0067;
create table t_create_cast_0067
(
    time time with time zone
);

--step3:insert into显式调用;expect:插入数据成功
insert into t_create_cast_0067
values (cast('185628 pst' as time with time zone));

--step4:update显式调用;expect:修改数据成功
select *
from t_create_cast_0067;
update t_create_cast_0067
set time=cast('192830 pst' as time with time zone);
select *
from t_create_cast_0067;

--step5:非赋值模式下显式调用;expect:调用成功
select *
from t_create_cast_0067
where time = cast('192830 pst' as time with time zone);

--step6:清理环境;expect:清理成功
drop cast if exists (text as time without time zone) cascade;
drop table if exists t_create_cast_0067;
