

-- @testpoint: 建立implicit的i/o转换关系，任何环境隐含调用成功

--step1:建立implicit的i/o转换关系;expect:创建成功
drop cast if exists (text as time without time zone) cascade;
create cast(text as time without time zone) with inout as implicit;

--step2:建立列存表;expect:建表成功
drop table if exists t_create_cast_0066;
create table t_create_cast_0066(time time without time zone) with (orientation = column);

--step3:insert into隐含调用;expect:插入数据成功
insert into t_create_cast_0066 values('185628');

--step4:update隐含调用;expect:修改数据成功
select * from t_create_cast_0066;
update t_create_cast_0066 set time='192830';
select * from t_create_cast_0066;

--step5:非赋值模式下隐含调用;expect:调用成功
select * from t_create_cast_0066 where time='192830';

--step6:清理环境;expect:清理成功
drop cast if exists (text as time without time zone) cascade;
drop table if exists t_create_cast_0066;

