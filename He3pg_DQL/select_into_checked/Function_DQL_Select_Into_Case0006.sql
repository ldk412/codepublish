
-- @testpoint: 指定分区键的值查询分区表，from子句 表名 as 别名（列别名）
-- @owner: yuchen

--test1: 指定分区键的值查询分区表，from子句 表名 as 别名（列别名）
--step1: 建分区表; expect: 成功
drop table if exists t_select_into_0006_1;
create table t_select_into_0006_1(id int,c_text text) partition by hash (id);

-- 创建4个分区
CREATE TABLE employees_part_1 PARTITION OF t_select_into_0006_1
    FOR VALUES WITH (MODULUS 4, REMAINDER 0);

CREATE TABLE employees_part_2 PARTITION OF t_select_into_0006_1
    FOR VALUES WITH (MODULUS 4, REMAINDER 1);

CREATE TABLE employees_part_3 PARTITION OF t_select_into_0006_1
    FOR VALUES WITH (MODULUS 4, REMAINDER 2);

CREATE TABLE employees_part_4 PARTITION OF t_select_into_0006_1
    FOR VALUES WITH (MODULUS 4, REMAINDER 3);

--step2: 插入数据; expect: 成功
insert into t_select_into_0006_1 values(1,'abcd');
insert into t_select_into_0006_1 values(2,'abcde');
insert into t_select_into_0006_1 values(3,'abcdefg');
insert into t_select_into_0006_1 values(4,'sdfgfhjj');

--step3: 查询表数据并将结果插入到表; expect: 成功
select * into t_select_into_0006_2 from t_select_into_0006_1 partition;

--step4: 查询插入的表; expect: 成功
select * from t_select_into_0006_2;

--step5: 清理环境; expect: 成功
drop table if exists t_select_into_0006_1;
drop table if exists t_select_into_0006_2;
