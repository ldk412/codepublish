
-- @testpoint: 指定视图名结合subpartition查询数据
-- @owner: yuchen

--step1: 建分区表; expect: 成功
drop table if exists t_select_into_0041_1;
create table t_select_into_0041_1(id int,num int) partition by hash (id);

-- 创建4个分区
CREATE TABLE employees_part_1 PARTITION OF t_select_into_0041_1
    FOR VALUES WITH (MODULUS 4, REMAINDER 0);

CREATE TABLE employees_part_2 PARTITION OF t_select_into_0041_1
    FOR VALUES WITH (MODULUS 4, REMAINDER 1);

CREATE TABLE employees_part_3 PARTITION OF t_select_into_0041_1
    FOR VALUES WITH (MODULUS 4, REMAINDER 2);

CREATE TABLE employees_part_4 PARTITION OF t_select_into_0041_1
    FOR VALUES WITH (MODULUS 4, REMAINDER 3);

--step2: 插入数据; expect: 成功
insert into t_select_into_0041_1 values(1,5);
insert into t_select_into_0041_1 values(2,6);
insert into t_select_into_0041_1 values(3,7);
insert into t_select_into_0041_1 values(4,8);

--step3: 创建视图; expect: 成功
create view v_select_into_0041_1 as select * from t_select_into_0041_1 subpartition (sp1);

--step4: 查询视图并将结果插入表; expect: 成功
select * into t_select_into_0041_2 from v_select_into_0041_1 subpartition (sp1);

--step5: 清理环境; expect: 成功
drop view if exists v_select_into_0041_1;
drop table if exists t_select_into_0041_1;
drop table if exists t_select_into_0041_2;
