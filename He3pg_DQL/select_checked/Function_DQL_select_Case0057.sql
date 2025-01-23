
-- @testpoint: 多个子查询带有NULL目标列的union all语句测试
-- @owner: yuchen

--step1:创建表;expect:创建成功
drop table if exists t_dml_select_0006;
create table t_dml_select_0006(
    checkoutdate int8 null,
    eversion int4 null default 1,
    eminorversion int4 null
);

--step2:执行union all语句;expect:执行成功
select '123' as checkoutdate, null as eversion, null as eminorversion
union all
select checkoutdate,eversion,eminorversion from t_dml_select_0006;

--step3:删除表;expect:删除成功
drop table t_dml_select_0006;
