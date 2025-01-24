-- @owner: linruichao
-- @testpoint: 行分区表创建btree表达式索引,合理报错

--1.创建表
DROP TABLE IF EXISTS test_index_table_248;
CREATE TABLE test_index_table_248 (
  id INT,
  name VARCHAR
) PARTITION BY RANGE (id);
CREATE TABLE test_index_table_248_p1 PARTITION OF test_index_table_248
    FOR VALUES FROM (MINVALUE) TO (100);
CREATE TABLE test_index_table_248_p2 PARTITION OF test_index_table_248
    FOR VALUES FROM (100) TO (1000);
CREATE TABLE test_index_table_248_p3 PARTITION OF test_index_table_248
    FOR VALUES FROM (1000) TO (MAXVALUE);

--2.插入数据
insert into test_index_table_248 values (generate_series(1,2000),'test');
--3.创建索引
CREATE INDEX exp_local_p1 ON test_index_table_248_p1 USING BTREE ((id + 2));
CREATE INDEX exp_local_p2 ON test_index_table_248_p2 USING BTREE ((id + 2));
CREATE INDEX exp_local_p3 ON test_index_table_248_p3 USING BTREE ((id + 2));

--4.解析索引
SET ENABLE_SEQSCAN=off;
explain select  * from test_index_table_248 where (id+2)>300;

--5.查询结果
SET ENABLE_SEQSCAN=off;
select  count(*) from test_index_table_248 where (id+2)>300;

--6.创建索引
create index exp_global on test_index_table_248 using btree((id+2));

--解析索引
SET ENABLE_SEQSCAN=off;
explain select  * from test_index_table_248 where id>300;

--7.查询结果
SET ENABLE_SEQSCAN=off;
select  count(*) from test_index_table_248 where id>300;

--tearDown
drop table if exists test_index_table_248 cascade;