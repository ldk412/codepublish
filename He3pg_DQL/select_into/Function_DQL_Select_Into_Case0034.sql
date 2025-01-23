
-- @testpoint: select into结合with子句
-- @owner: yuchen

--step1: 建表; expect: 成功
drop table if exists t_select_into_0035_1;
create table t_select_into_0035_1(id int,c_text text);

--step2: 插入数据; expect: 成功
insert into t_select_into_0035_1 values(1,'h');
insert into t_select_into_0035_1 values(2,'G');
insert into t_select_into_0035_1 values(3,'f');
insert into t_select_into_0035_1 values(4,'E');
insert into t_select_into_0035_1 values(5,'d');
insert into t_select_into_0035_1 values(6,'C');
insert into t_select_into_0035_1 values(7,'b');
insert into t_select_into_0035_1 values(8,'a');

--step3: 查询表数据并将结果插入到表; expect: 成功
with temp_t (cl) as  (select c_text from t_select_into_0035_1) select * into t_select_into_0035_2 from temp_t;
with temp_t as  (select c_text from t_select_into_0035_1) select * into t_select_into_0035_3 from temp_t as s1;
with temp_t as  (select * from t_select_into_0035_1) select * into t_select_into_0035_4 from temp_t as s1(c1);
with temp_t as  (select * from t_select_into_0035_1) select * into t_select_into_0035_5 from temp_t s1(c1,c2);

--step4: 查询插入的表; expect: 成功
select * from t_select_into_0035_2;
select * from t_select_into_0035_3;
select * from t_select_into_0035_4;
select * from t_select_into_0035_5;

--step5: 清理环境; expect: 成功
drop table if exists t_select_into_0035_1;
drop table if exists t_select_into_0035_2;
drop table if exists t_select_into_0035_3;
drop table if exists t_select_into_0035_4;
drop table if exists t_select_into_0035_5;
