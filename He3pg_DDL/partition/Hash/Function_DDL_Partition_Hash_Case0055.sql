-- @testpoint: Hash分区表结合LIKE INCLUDING  DEFAULTS参数
-- @owner: fanfada

--step1：创建hash分区表 expect：成功
drop table if exists partition_hash_tab;
drop table if exists partition_hash_tab_like;
-- 创建 partition_hash_tab 表
create table if not exists partition_hash_tab
(
    id           INTEGER,
    use_filename VARCHAR(20),
    filename     VARCHAR(255) default 'test01',
    text         VARCHAR(2000)
) partition by hash (id);
-- 按 id 字段进行哈希分区

-- 创建 partition_hash_tab 的第一个分区 p1
create table partition_hash_tab_p1 partition of partition_hash_tab for values with (modulus 2, remainder 0);

-- 创建 partition_hash_tab 的第二个分区 p2
create table partition_hash_tab_p2 partition of partition_hash_tab for values with (modulus 2, remainder 1);


--step2：插入数据 expect：成功
insert into partition_hash_tab(id, use_filename, text)
values (1, '张三', '老师');
insert into partition_hash_tab(id, use_filename, text)
values (2, '张三', '老师');

--step3：使用like参数建表 expect：成功
create table partition_hash_tab_like
(
    like partition_hash_tab including defaults
);

--step4：插入数据 expect：成功
insert into partition_hash_tab_like(id, use_filename, text)
values (3, '李四', '学生');
insert into partition_hash_tab_like(id, use_filename, text)
values (4, '李四', '学生');

--step5：查询数据 expect：成功
select *
from partition_hash_tab_like;

--step6：清理环境 expect：成功
drop table if exists partition_hash_tab;
drop table if exists partition_hash_tab_like;
