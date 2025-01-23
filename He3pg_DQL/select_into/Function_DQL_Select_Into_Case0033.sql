
-- @testpoint: fetch,指定从第一行开始返回的行数
-- @owner: yuchen

--step1: 建表; expect: 成功
drop table if exists t_select_into_0034_1;
create table t_select_into_0034_1(id int,c_text text);

--step2: 插入数据; expect: 成功
insert into t_select_into_0034_1 values(1,'h');
insert into t_select_into_0034_1 values(2,'G');
insert into t_select_into_0034_1 values(3,'f');
insert into t_select_into_0034_1 values(4,'E');
insert into t_select_into_0034_1 values(5,'d');
insert into t_select_into_0034_1 values(6,'C');
insert into t_select_into_0034_1 values(7,'b');
insert into t_select_into_0034_1 values(8,'a');

--step3: 查询表数据并将结果插入到表; expect: 成功
select * into t_select_into_0034_2 from t_select_into_0034_1 fetch first 5 rows only;
select * into t_select_into_0034_3 from t_select_into_0034_1 fetch next row only;

--step4: 查询插入的表; expect: 成功
select * from t_select_into_0034_2;
select * from t_select_into_0034_3;

--step5: 清理环境; expect: 成功
drop table if exists t_select_into_0034_1;
drop table if exists t_select_into_0034_2;
drop table if exists t_select_into_0034_3;
