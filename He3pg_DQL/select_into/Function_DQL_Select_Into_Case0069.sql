
-- @owner yuchen
-- @testpoint: 结合union取并集，搭配不支持关键字，合理报错

--step1: 建表; expect: 成功
drop table if exists t_select_into_0077_1;
create table t_select_into_0077_1 (id int,c_clob varchar(10));
drop table if exists t_select_into_0077_2;
create table t_select_into_0077_2 (id int,c_clob varchar(10));

--step2: 插入数据; expect: 成功
insert into t_select_into_0077_1 values(1,'a');
insert into t_select_into_0077_1 values(1,'b');
insert into t_select_into_0077_1 values(1,'c');
insert into t_select_into_0077_1 values(1,'d');
insert into t_select_into_0077_2 values(1,'a');
insert into t_select_into_0077_2 values(2,'f');
insert into t_select_into_0077_2 values(2,'g');
insert into t_select_into_0077_2 values(2,'h');

--step3: 查询数据并将结果插入到表; expect: 失败
select * into t_select_into_0077_3 from t_select_into_0077_1 order by c_clob desc union select * from t_select_into_0077_2;
select * into t_select_into_0077_4 from t_select_into_0077_1 limit 2 union select * from t_select_into_0077_2;
select * into t_select_into_0077_5 from t_select_into_0077_1 for update union select * from t_select_into_0077_2;
select * into t_select_into_0077_6 from t_select_into_0077_1 for no key update union select * from t_select_into_0077_2;
select * into t_select_into_0077_7 from t_select_into_0077_1 for share union select * from t_select_into_0077_2;
select * into t_select_into_0077_8 from t_select_into_0077_1 for key share union select * from t_select_into_0077_2;

--step4: 清理环境; expect: 成功
drop table if exists t_select_into_0077_1;
drop table if exists t_select_into_0077_2;