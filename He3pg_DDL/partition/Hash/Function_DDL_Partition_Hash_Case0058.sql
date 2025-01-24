-- @testpoint: Hash分区表结合LIKE INCLUDING  RELOPTIONS参数
-- @owner: fanfada

--step1：创建hash分区表 expect：成功
drop table if exists partition_hash_tab;
create table partition_hash_tab
(
    id           INTEGER
        constraint partition_hash_tab_id_nn not null,
    use_filename VARCHAR(20),
    filename     VARCHAR(255),
    text         VARCHAR(2000)
) with (fillfactor = 50);
-- 设置表的填充因子为 50

--step2：插入数据 expect：成功
insert into partition_hash_tab values(1,'张三','数学','老师');

--step3：使用like参数建表 expect：成功
CREATE TABLE partition_hash_tab_like (LIKE partition_hash_tab);


--step4：插入数据 expect：成功
INSERT INTO partition_hash_tab_like (id, use_filename, filename, text) VALUES (1, '李四', '数学系', '学生');


--step5：清理环境 expect：成功
drop table if exists partition_hash_tab;
drop table if exists partition_hash_tab_like;
