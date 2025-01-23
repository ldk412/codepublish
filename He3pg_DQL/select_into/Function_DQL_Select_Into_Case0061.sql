
-- @owner yuchen
-- @testpoint: 结合window子句，窗口定义窗口框架rows between and

--step1: 建表; expect: 成功
drop table if exists t_select_into_0069_1;
create table t_select_into_0069_1 (id int,c_clob varchar(10));

--step2: 插入数据; expect: 成功
insert into t_select_into_0069_1 values(1,'x');
insert into t_select_into_0069_1 values(1,'n');
insert into t_select_into_0069_1 values(1,'e');
insert into t_select_into_0069_1 values(1,'j');
insert into t_select_into_0069_1 values(2,'q');
insert into t_select_into_0069_1 values(2,'l');
insert into t_select_into_0069_1 values(2,'t');
insert into t_select_into_0069_1 values(2,'v');

--step3: 查询数据并将结果插入到表; expect: 成功
select *,first_value(c_clob) over w into t_select_into_0069_2 from t_select_into_0069_1 window w as (partition by id rows between current row and current row);
select *,first_value(c_clob) over w into t_select_into_0069_3 from t_select_into_0069_1 window w as (partition by id rows between unbounded preceding and unbounded following);
select *,first_value(c_clob) over w into t_select_into_0069_4 from t_select_into_0069_1 window w as (partition by id rows between 1 preceding and 1 following);

--step4: 查询新建表; expect: 成功
select * from t_select_into_0069_2;
select * from t_select_into_0069_3;
select * from t_select_into_0069_4;

--step5: 清理环境; expect: 成功
drop table if exists t_select_into_0069_1;
drop table if exists t_select_into_0069_2;
drop table if exists t_select_into_0069_3;
drop table if exists t_select_into_0069_4;