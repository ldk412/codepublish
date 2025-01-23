-- @owner: linruichao
-- @testpoint: 分区表列约束default,unique,foreign key的同时创建唯一索引,合理报错

-- 1.创建分区表
CREATE TABLE foreign_key_table (i INT UNIQUE) PARTITION BY RANGE (i);
CREATE TABLE foreign_key_table_p1 PARTITION OF foreign_key_table FOR VALUES FROM (MINVALUE) TO (10);
create table foreign_key_table1(i int unique);

-- 创建哈希分区表
CREATE TABLE hash_tb (i INT, c VARCHAR DEFAULT 'rr',x INT) PARTITION BY HASH (i);
CREATE TABLE hash_tb_h1 PARTITION OF hash_tb FOR VALUES WITH (MODULUS 2, REMAINDER 0);
CREATE TABLE hash_tb_h2 PARTITION OF hash_tb FOR VALUES WITH (MODULUS 2, REMAINDER 1);
ALTER TABLE hash_tb_h1 ADD CONSTRAINT fk_hash_tb_h1 FOREIGN KEY (x) REFERENCES foreign_key_table (i);
ALTER TABLE hash_tb_h2 ADD CONSTRAINT fk_hash_tb_h2 FOREIGN KEY (x) REFERENCES foreign_key_table (i);

-- 创建范围分区表
CREATE TABLE range_tb (i INT,c VARCHAR DEFAULT 'rr',x INT ) PARTITION BY RANGE (x);
CREATE TABLE range_tb_p1 PARTITION OF range_tb FOR VALUES FROM (MINVALUE) TO (10);
CREATE TABLE range_tb_p2 PARTITION OF range_tb FOR VALUES FROM (10) TO (MAXVALUE);
ALTER TABLE range_tb_p1 ADD CONSTRAINT fk_range_tb_p1 FOREIGN KEY (x) REFERENCES foreign_key_table (i);
ALTER TABLE range_tb_p2 ADD CONSTRAINT fk_range_tb_p2 FOREIGN KEY (x) REFERENCES foreign_key_table (i);

-- 创建列表分区表
CREATE TABLE list_tb (i INT,c VARCHAR DEFAULT 'rr',x INT) PARTITION BY LIST (x);
CREATE TABLE list_tb_p1_list PARTITION OF list_tb  FOR VALUES IN (10, 20);
CREATE TABLE list_tb_p1_list1 PARTITION OF list_tb FOR VALUES IN (30, 40);
ALTER TABLE list_tb_p1_list ADD CONSTRAINT fk_list_tb_p1_list FOREIGN KEY (x) REFERENCES foreign_key_table1 (i);
ALTER TABLE list_tb_p1_list1 ADD CONSTRAINT fk_list_tb_p1_list1 FOREIGN KEY (x) REFERENCES foreign_key_table1 (i);

-- 2.创建唯一索引
create unique index i_idx on hash_tb(i);
create unique index x_range_idx on range_tb(x);
create unique index x_list_idx on list_tb(x);

-- 3.插入数据
insert into hash_tb values(1,'dd'),(1,'ee');
insert into hash_tb values(generate_series(10,90000));
insert into range_tb values(2,'asd',2),(2,'ddd',2);
insert into foreign_key_table1 values (10);
insert into list_tb values(4,'dd2',10),(5,'e2e',10);

-- 4.查看索引
SET ENABLE_SEQSCAN=off;
explain select i from  hash_tb;
explain select x from range_tb;
explain select x from list_tb;

--tearDown
drop table if exists hash_tb cascade;
drop table if exists foreign_key_table cascade;
drop table if exists foreign_key_table1 cascade;
drop table if exists range_tb cascade;
drop table if exists list_tb cascade;
