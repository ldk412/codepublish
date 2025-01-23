
-- @testpoint: from子句调用函数
-- @owner yuchen

--step1: 调用函数建表; expect: 成功
select * into t_select_into_0051_1 from bit_length('world') as s1(c1);
select * into t_select_into_0051_2 from btrim('sring' , 'ing') s1;

--step2: 查询新建表; expect: 成功
select * from t_select_into_0051_1;
select * from t_select_into_0051_2;

--step3: 清理环境; expect: 成功
drop table if exists t_select_into_0051_1;
drop table if exists t_select_into_0051_2;