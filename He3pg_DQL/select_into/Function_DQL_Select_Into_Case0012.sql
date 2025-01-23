
-- @testpoint: subpartition关键字查询
-- @owner: yuchen

--test1: subpartition关键字查询
--step1: 建分区表; expect: 成功
drop table if exists t_select_into_0012_2;
drop table if exists t_select_into_0012_1;
create table t_select_into_0012_1(id int,num int) partition by hash (id);

-- 创建 4 个哈希分区
CREATE TABLE sales_1 PARTITION OF t_select_into_0012_1
    FOR VALUES WITH (MODULUS 4, REMAINDER 0);

CREATE TABLE sales_2 PARTITION OF t_select_into_0012_1
    FOR VALUES WITH (MODULUS 4, REMAINDER 1);

CREATE TABLE sales_3 PARTITION OF t_select_into_0012_1
    FOR VALUES WITH (MODULUS 4, REMAINDER 2);

CREATE TABLE sales_4 PARTITION OF t_select_into_0012_1
    FOR VALUES WITH (MODULUS 4, REMAINDER 3);

--step2: 插入数据; expect: 成功
insert into t_select_into_0012_1 values(1,5);
insert into t_select_into_0012_1 values(2,6);
insert into t_select_into_0012_1 values(3,7);
insert into t_select_into_0012_1 values(4,8);

--step3: 查询表数据并将结果插入到表; expect: 成功
select * into t_select_into_0012_2 from t_select_into_0012_1 subpartition;

--step4: 清理环境; expect: 成功
drop table if exists t_select_into_0012_1;
drop table if exists t_select_into_0012_2;
