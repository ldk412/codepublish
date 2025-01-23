
-- @testpoint: 指定分区名查询分区表，字段名起别名省略as
-- @owner: yuchen

--test1: 指定分区名查询分区表，字段名起别名省略as
--step1: 建分区表; expect: 成功
drop table if exists t_select_into_0005_1;
create table t_select_into_0005_1(id int,c_text text) partition by hash (id);

-- 创建4个分区
CREATE TABLE employees_part_1 PARTITION OF t_select_into_0005_1
    FOR VALUES WITH (MODULUS 4, REMAINDER 0);

CREATE TABLE employees_part_2 PARTITION OF t_select_into_0005_1
    FOR VALUES WITH (MODULUS 4, REMAINDER 1);

CREATE TABLE employees_part_3 PARTITION OF t_select_into_0005_1
    FOR VALUES WITH (MODULUS 4, REMAINDER 2);

CREATE TABLE employees_part_4 PARTITION OF t_select_into_0005_1
    FOR VALUES WITH (MODULUS 4, REMAINDER 3);


--step2: 插入数据; expect: 成功
insert into t_select_into_0005_1 values(1,'abcd');
insert into t_select_into_0005_1 values(2,'abcde');
insert into t_select_into_0005_1 values(3,'abcdefg');
insert into t_select_into_0005_1 values(4,'sdfgfhjj');

--step3: 查询表数据; expect: 成功
-- 查看 employees 表的分区信息
SELECT * FROM t_select_into_0005_1;


--step5: 清理环境; expect: 成功
drop table if exists t_select_into_0005_1;
drop table if exists t_select_into_0005_2;
