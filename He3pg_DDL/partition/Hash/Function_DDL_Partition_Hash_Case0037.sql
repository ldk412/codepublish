-- @testpoint: Hash分区表结合列约束（not null）
-- @owner: fanfada

--step1：创建Hash分区表 expect：成功
DROP TABLE IF EXISTS partition_hash_tab;
create table if not exists partition_hash_tab
(
    id           INT,
    use_filename VARCHAR(20),
    filename     VARCHAR(255),
    text         VARCHAR(2000)
) partition by hash (id);

-- 创建两个分区
create table if not exists partition_hash_tab_p1 partition of partition_hash_tab for values with (modulus 2, remainder 0); -- 第一个分区，余数为 0
create table if not exists partition_hash_tab_p2 partition of partition_hash_tab for values with (modulus 2, remainder 1);


--step2：插入数据 expect：成功
insert into partition_hash_tab values(1,'李','李四','数学老师');
insert into partition_hash_tab values(2,'王','王五','物理老师');

--step3：查询数据 expect：成功
select * from partition_hash_tab;

--step4：清理环境 expect：成功
drop table if exists partition_hash_tab;
