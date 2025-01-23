
-- @testpoint: order by 列名 using >,使用运算符降序排序
-- @owner: yuchen

--step1: 建表; expect: 成功
drop table if exists t_select_into_0024_1;
create table t_select_into_0024_1(id int,c_text text);

--step2: 插入数据; expect: 成功
insert into t_select_into_0024_1 values(1,'a');
insert into t_select_into_0024_1 values(2,'b');
insert into t_select_into_0024_1 values(3,'c');
insert into t_select_into_0024_1 values(4,'d');
insert into t_select_into_0024_1 values(5,'e');
insert into t_select_into_0024_1 values(6,'f');
insert into t_select_into_0024_1 values(7,'g');
insert into t_select_into_0024_1 values(8,'h');

--step3: 查询表数据并将结果插入到表; expect: 成功
select * into t_select_into_0024_2 from t_select_into_0024_1 order by id using >;

--step4: 查询插入的表; expect: 成功
select * from t_select_into_0024_2;

--step5: 清理环境; expect: 成功
drop table if exists t_select_into_0024_1;
drop table if exists t_select_into_0024_2;
