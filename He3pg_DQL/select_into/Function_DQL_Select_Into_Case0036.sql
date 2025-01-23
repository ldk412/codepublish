
-- @testpoint: select into结合with recursive建表，子查询引用自己，声明物化及非物化
-- @owner: yuchen

--step1: select into结合with建表; expect: 成功
with recursive t1(a) as not materialized (select 100),t(n) as materialized (values (1) union all select n+1 from t where n < (select max(a) from t1)) select sum(n) into t_select_into_0037_1 from t;

--step2: 清理环境; expect: 成功
drop table if exists t_select_into_0037_1;
