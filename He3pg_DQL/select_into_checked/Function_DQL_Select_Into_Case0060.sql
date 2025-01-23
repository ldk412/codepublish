
-- @owner yuchen
-- @testpoint: 结合window子句，窗口定义order by声明升序、降序、使用运算符

--step1: 建表; expect: 成功
drop table if exists t_select_into_0068_1;
create table t_select_into_0068_1 (id int,c_clob varchar(10));

--step2: 插入数据; expect: 成功
insert into t_select_into_0068_1 values(1,'x');
insert into t_select_into_0068_1 values(1,null);
insert into t_select_into_0068_1 values(2,null);
insert into t_select_into_0068_1 values(2,'j');
insert into t_select_into_0068_1 values(3,'q');
insert into t_select_into_0068_1 values(3,'l');
insert into t_select_into_0068_1 values(4,'t');
insert into t_select_into_0068_1 values(4,'v');

--step3: 查询数据并将结果插入到表; expect: 成功
select *,first_value(c_clob) over w into t_select_into_0068_2 from t_select_into_0068_1 window w as (partition by id order by c_clob asc nulls first);
select *,first_value(c_clob) over w into t_select_into_0068_3 from t_select_into_0068_1 window w as (partition by id order by c_clob desc nulls last);
select *,first_value(c_clob) over w into t_select_into_0068_4 from t_select_into_0068_1 window w as (partition by id order by c_clob using >);

--step4: 查询新建表; expect: 成功
select * from t_select_into_0068_2;
select * from t_select_into_0068_3;
select * from t_select_into_0068_4;

--step5: 清理环境; expect: 成功
drop table if exists t_select_into_0068_1;
drop table if exists t_select_into_0068_2;
drop table if exists t_select_into_0068_3;
drop table if exists t_select_into_0068_4;