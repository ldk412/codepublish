
-- @testpoint: select into结合with子句，语法错误，合理报错
-- @owner: yuchen

--step1: 省略recursive，子查询引用自己; expect: 失败
with t1(a) as (select 100),t(n) as (values (1) union all select n+1 from t where n < (select max(a) from t1)) select sum(n) into t_select_into_0036_1 from t;

--step2: recursive在with之前; expect: 失败
recursive with t1(a) as (select 100),t(n) (values (1) union all select n+1 from t where n < (select max(a) from t1)) select sum(n) into t_select_into_0036_2 from t;
