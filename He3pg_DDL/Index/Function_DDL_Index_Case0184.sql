-- @owner: linruichao
-- @testpoint: if not exists创建索引：合理报错

--step1:建普通表、建索引;expect:部分步骤合理报错
DROP TABLE if EXISTS test_index_table_184 CASCADE;
CREATE TABLE test_index_table_184 (c_int int) PARTITION BY RANGE (c_int);


drop index if exists index_184_01;
select relname from pg_class where relname like 'index_184_%';

CREATE TABLE tb_btree_partition_p1 PARTITION OF test_index_table_184 FOR VALUES FROM (MINVALUE) TO (100);
CREATE TABLE tb_btree_partition_p2 PARTITION OF test_index_table_184 FOR VALUES FROM (100) TO (1000);
CREATE TABLE tb_btree_partition_p3 PARTITION OF test_index_table_184 FOR VALUES FROM (1000) TO (5000);
CREATE TABLE tb_btree_partition_p4 PARTITION OF test_index_table_184 FOR VALUES FROM (5000) TO (10001);
select relname from pg_class where relname like 'index_184_%';
explain (costs off) select * from test_index_table_184 where c_int >= 50 group by c_int;

--step1:清理环境;expect:
DROP TABLE if EXISTS test_index_table_184 CASCADE;