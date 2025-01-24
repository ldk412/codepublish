-- @testpoint: Hash分区表结合LIKE INCLUDING  CONSTRAINTS参数 插入0和负数时合理报错
-- @owner: fanfada

--step1：创建hash分区表 expect：成功
drop table if exists partition_hash_tab;
drop table if exists partition_hash_tab_like;
-- 创建 partition_hash_tab 表
create table if not exists partition_hash_tab
(
    id           INTEGER check (id > 0),
    use_filename VARCHAR(20),
    filename     VARCHAR(255),
    text         VARCHAR(2000)
) partition by hash (id);
-- 按 id 字段进行哈希分区

-- 创建 partition_hash_tab 的第一个分区 p1
create table partition_hash_tab_p1 partition of partition_hash_tab for values with (modulus 2, remainder 0);

-- 创建 partition_hash_tab 的第二个分区 p2
create table partition_hash_tab_p2 partition of partition_hash_tab for values with (modulus 2, remainder 1);


--step2：插入正确数据 expect：成功
insert into partition_hash_tab
values (10, '张三', '数学', '老师');

--step3：插入数据id=0 expect：check约束导致合理报错
insert into partition_hash_tab
values (0, '张三', '数学', '老师');

--step4：插入数据id为负数 expect：check约束导致合理报错
insert into partition_hash_tab
values (-10, '张三', '数学', '老师');

--step5：查看数据 expect：只有step2中插入的数值
select *
from partition_hash_tab;

--step6：使用like参数建表 expect：成功
create table partition_hash_tab_like
(
    like partition_hash_tab including constraints
);

--step7：插入正确数据 expect：成功
insert into partition_hash_tab_like
values (3, '李四', '数学系', '学生');

--step8：插入数据id为负数 expect：check约束导致合理报错
insert into partition_hash_tab_like
values (-4, '李四', '数学系', '学生');

--step9：查看数据 expect：只有step7中插入的数值
select *
from partition_hash_tab_like;

--step10：清理环境 expect：成功
drop table if exists partition_hash_tab;
drop table if exists partition_hash_tab_like;
