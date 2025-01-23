
-- @testpoint: order by,按照纯英文不区分大小写排序
-- @owner: yuchen

--step1: 建表; expect: 成功
drop table if exists t_select_into_0026_1;
create table t_select_into_0026_1(id int,c_text text);

--step2: 插入数据; expect: 成功
insert into t_select_into_0026_1 values(1,'h');
insert into t_select_into_0026_1 values(2,'G');
insert into t_select_into_0026_1 values(3,'f');
insert into t_select_into_0026_1 values(4,'E');
insert into t_select_into_0026_1 values(5,'d');
insert into t_select_into_0026_1 values(6,'C');
insert into t_select_into_0026_1 values(7,'b');
insert into t_select_into_0026_1 values(8,'a');

--step3: 查询表数据并将结果插入到表; expect: 成功
select * into t_select_into_0026_2 from t_select_into_0026_1 order by lower (c_text);

--step4: 查询插入的表; expect: 成功
select * from t_select_into_0026_2;

--step5: 清理环境; expect: 成功
drop table if exists t_select_into_0026_1;
drop table if exists t_select_into_0026_2;
