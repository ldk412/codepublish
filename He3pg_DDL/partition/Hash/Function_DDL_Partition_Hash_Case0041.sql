-- @testpoint: Hash分区表结合列约束（default）默认值和数据类型匹配
-- @owner: fanfada

--step1：创建hash分区表 expect：成功
drop table if exists partition_hash_tab;
create table if not exists partition_hash_tab
(
    id       INT check (id > 0),
    name     VARCHAR(20),
    filename VARCHAR(255),
    text     VARCHAR(2000)
) partition by hash (id);
-- 按 id 列进行哈希分区

-- 创建分区 p1
CREATE TABLE IF NOT EXISTS partition_hash_tab_p1 PARTITION OF partition_hash_tab
    FOR VALUES WITH (MODULUS 2, REMAINDER 0);

-- 创建分区 p2
CREATE TABLE IF NOT EXISTS partition_hash_tab_p2 PARTITION OF partition_hash_tab
    FOR VALUES WITH (MODULUS 2, REMAINDER 1);


--step2：插入数据 expect：成功
insert into  partition_hash_tab values(1,'zhang','text','hahahahah');
insert into  partition_hash_tab values(100,'zhang','text','hahahahah');
insert into  partition_hash_tab (name,filename,text )  values('zhang','text','hahahahah');

--step3：查询数据 expect：成功
select * from partition_hash_tab order by id;

--step4：清理环境 expect：成功
drop table if exists partition_hash_tab;
