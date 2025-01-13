-- @owner: opentestcase005
-- @date: 2020/11/12
-- @testpoint: PLAN_TABLE进行update操作
-- @modified by opentestcase036 2022/12/22 修改预期结果以适配最新代码

--step1:建表 expect:成功
drop table if exists t_explain_0024;
create table t_explain_0024(a int, b int);

--step2:插入数据 expect:成功
insert into t_explain_0024 values(generate_series(1,500),generate_series(500,1000));

--step3:使用EXPLAIN PLAN语句 expect:返回EXPLAIN SUCCESS
explain plan set statement_id='TPCH-Q4' for select count(*) from t_explain_0024;

--step4:查询PLAN_TABLE，标签信息也存储于PLAN_TABLE中 expect:成功
SELECT statement_id,operation FROM PLAN_TABLE;

--step5:PLAN_TABLE使用update语句 expect:成功
update PLAN_TABLE set statement_id = 'TPCH-Q5' where operation = 'AGGREGATE';

--step6:清理PLAN_TABLE表信息 expect:成功
delete from PLAN_TABLE;

--step7:删除表样 expect:成功
drop table t_explain_0024;
