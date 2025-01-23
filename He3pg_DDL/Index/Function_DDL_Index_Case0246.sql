-- @owner: linruichao
-- @testpoint: 列存分区表创建psort 组合索引,合理报错

--1. 创建表
CREATE TABLE tb_partition (
  id INT,
  name VARCHAR
) PARTITION BY RANGE (id);
CREATE TABLE tb_partition_p1 PARTITION OF tb_partition FOR VALUES FROM (MINVALUE) TO (100);
CREATE TABLE tb_partition_p2 PARTITION OF tb_partition FOR VALUES FROM (100) TO (1000);
CREATE TABLE tb_partition_p3 PARTITION OF tb_partition FOR VALUES FROM (1000) TO (MAXVALUE);

--2. 插入数据
insert into tb_partition values (generate_series(1,20000), 'test');

--3.创建索引
CREATE INDEX team_idx_p1 ON tb_partition_p1 USING BTREE (id, name);
CREATE INDEX team_idx_p2 ON tb_partition_p2 USING BTREE (id, name);
CREATE INDEX team_idx_p3 ON tb_partition_p3 USING BTREE (id, name);

--4.查询索引
SET ENABLE_SEQSCAN=off;
explain select count(*) from tb_partition where id>5 and name = 'ess';

--5.删除表
drop table if exists tb_partition cascade;
