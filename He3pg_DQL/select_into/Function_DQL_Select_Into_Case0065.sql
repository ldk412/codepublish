
-- @owner yuchen
-- @testpoint: 结合window子句，窗口定义窗口框架range

--step1: 建表; expect: 成功
drop table if exists t_select_into_0073_1;
create table t_select_into_0073_1 (id int,c_clob varchar(10));

--step2: 插入数据; expect: 成功
insert into t_select_into_0073_1 values(1,'a');
insert into t_select_into_0073_1 values(1,'b');
insert into t_select_into_0073_1 values(1,'c');
insert into t_select_into_0073_1 values(1,'d');
insert into t_select_into_0073_1 values(2,'e');
insert into t_select_into_0073_1 values(2,'f');
insert into t_select_into_0073_1 values(2,'g');
insert into t_select_into_0073_1 values(2,'h');

--step3: 查询数据并将结果插入到表; expect: 成功
select *,first_value(c_clob) over w into t_select_into_0073_2 from t_select_into_0073_1 window w as (partition by id range current row);
select *,first_value(c_clob) over w into t_select_into_0073_3 from t_select_into_0073_1 window w as (partition by id range unbounded preceding);

--step4: 查询新建表; expect: 成功
select * from t_select_into_0073_2;
select * from t_select_into_0073_3;

--step5: 清理环境; expect: 成功
drop table if exists t_select_into_0073_1;
drop table if exists t_select_into_0073_2;
drop table if exists t_select_into_0073_3;