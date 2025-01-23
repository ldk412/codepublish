-- @testpoint: 建立assignment的i/o转换关系，赋值模式隐含调用成功
-- @owner: fanfada

--step1:建立assignment的i/o转换关系;expect:创建成功
drop cast if exists (text as time without time zone) cascade;
create cast (text as time without time zone) with inout as assignment;

--step2:建立列存表;expect:建表成功
drop table if exists t_create_cast_0064;
create table t_create_cast_0064
(
    time time without time zone
);

--step3:insert into隐含调用;expect:插入数据成功
insert into t_create_cast_0064
values ('185628');

--step4:update隐含调用;expect:修改数据成功
select *
from t_create_cast_0064;
update t_create_cast_0064
set time='192830'
where time = (time without time zone '18:56:28');
select *
from t_create_cast_0064;

--step5:清理环境;expect:清理成功
drop cast if exists (text as time without time zone) cascade;
drop table if exists t_create_cast_0064;
