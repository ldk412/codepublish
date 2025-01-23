
-- @owner yuchen
-- @testpoint: 结合window子句，窗口定义窗口框架range preceding和range following搭配between and,合理报错

--step1: 建表; expect: 成功
drop table if exists t_select_into_0074_1;
create table t_select_into_0074_1 (id int,c_clob varchar(10));

--step2: 插入数据; expect: 成功
insert into t_select_into_0074_1 values(1,'a');
insert into t_select_into_0074_1 values(1,'b');
insert into t_select_into_0074_1 values(1,'c');
insert into t_select_into_0074_1 values(1,'d');
insert into t_select_into_0074_1 values(2,'e');
insert into t_select_into_0074_1 values(2,'f');
insert into t_select_into_0074_1 values(2,'g');
insert into t_select_into_0074_1 values(2,'h');

--step3: 查询数据并将结果插入到表; expect: 失败
select *,first_value(c_clob) over w into t_select_into_0074_2 from t_select_into_0074_1 window w as (partition by id range between 'a' preceding and unbounded following);
select *,first_value(c_clob) over w into t_select_into_0074_3 from t_select_into_0074_1 window w as (partition by id range between unbounded preceding and 'h' following);

--step4: 清理环境; expect: 成功
drop table if exists t_select_into_0074_1;