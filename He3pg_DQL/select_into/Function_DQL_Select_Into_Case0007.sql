
-- @testpoint: 指定多个分区键的值查询分区表

--test1: 指定多个分区键的值查询分区表
--step1: 建分区表; expect: 成功
drop table if exists t_select_into_0007_1;
create table t_select_into_0007_1(id int,c_text text) partition by range (id);

-- 创建 2020 年的分区
CREATE TABLE sales_2020 PARTITION OF t_select_into_0007_1
    FOR VALUES FROM ('1') TO ('10');

-- 创建 2021 年的分区
CREATE TABLE sales_2021 PARTITION OF t_select_into_0007_1
    FOR VALUES FROM ('11') TO ('20');

-- 创建 2022 年的分区
CREATE TABLE sales_2022 PARTITION OF t_select_into_0007_1
    FOR VALUES FROM ('21') TO ('30');


--step2: 插入数据; expect: 成功
insert into t_select_into_0007_1 values(1,'abcd');
insert into t_select_into_0007_1 values(2,'abcde');
insert into t_select_into_0007_1 values(3,'abcdefg');
insert into t_select_into_0007_1 values(4,'sdfgfhjj');

--step3: 查询表数据并将结果插入到表; expect: 成功
select * into t_select_into_0007_2 from t_select_into_0007_1 partition;

--step4: 查询插入的表; expect: 成功
select * from t_select_into_0007_2;

--step5: 清理环境; expect: 成功
drop table if exists t_select_into_0007_1;
drop table if exists t_select_into_0007_2;