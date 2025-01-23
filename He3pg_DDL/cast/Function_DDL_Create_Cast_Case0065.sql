-- @testpoint: 建立assignment的i/o转换关系，非赋值模式隐含调用则查询不到对应数据
-- @owner: fanfada

--step1:建立assignment的i/o转换关系;expect:创建成功
drop cast if exists (int4 as time without time zone) cascade;
create cast (int4 as time without time zone) with inout as assignment;

--step2:建立列存表;expect:建表成功
drop table if exists t_create_cast_0065;
create table t_create_cast_0065
(
    time time without time zone
);

--step3:插入数据;expect:插入数据成功
insert into t_create_cast_0065 values (cast(185628 as time without time zone));

insert into t_create_cast_0065 values (185629);

--step4:筛选条件非赋值模式隐含调用;expect:合理报错
select * from t_create_cast_0065 where time = 185628;

--step5:清理环境;expect:清理成功
drop cast if exists (text as time without time zone) cascade;
drop table if exists t_create_cast_0065;
