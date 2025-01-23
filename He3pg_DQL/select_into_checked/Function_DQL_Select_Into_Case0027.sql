
-- @testpoint: order by与group by子句一起使用，group by子句没有order by的字段,合理报错
-- @owner: yuchen

--step1: 建表; expect: 成功
drop table if exists t_select_into_0028_1;
create table t_select_into_0028_1(id int,c_text text);

--step2: 插入数据; expect: 成功
insert into t_select_into_0028_1 values(1,'a');
insert into t_select_into_0028_1 values(2,'a');
insert into t_select_into_0028_1 values(3,'b');
insert into t_select_into_0028_1 values(4,'b');
insert into t_select_into_0028_1 values(5,'c');
insert into t_select_into_0028_1 values(6,'c');
insert into t_select_into_0028_1 values(7,'d');
insert into t_select_into_0028_1 values(8,'d');

--step3: 查询表数据并将结果插入到表; expect: 失败
select c_text into t_select_into_0028_2 from t_select_into_0028_1 group by c_text order by id;

--step4: 清理环境; expect: 成功
drop table if exists t_select_into_0028_1;
