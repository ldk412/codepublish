
-- @owner yuchen
-- @testpoint: from子句调用函数并定义列

--step1: 创建函数; expect: 成功
create or replace function f_select_into_0088_1() returns record
    as 'select 1+1;'
    language sql;
/

--step2: 查询数据并将结果插入到表; expect: 成功
select * into t_select_into_0088_1 from f_select_into_0088_1() s1 (c int);
select * into t_select_into_0088_2 from f_select_into_0088_1() as (c int);

--step3: 查询新建表; expect: 成功
select * from t_select_into_0088_1;
select * from t_select_into_0088_2;

--step4: 清理环境; expect: 成功
drop function if exists f_select_into_0088_1();
drop table if exists t_select_into_0088_1;
drop table if exists t_select_into_0088_2;