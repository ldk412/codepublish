-- @owner: linruichao
-- @testpoint: 触发器：更新数据触发先drop index

--建普通表
DROP TABLE IF EXISTS test_index_table_168 CASCADE;

-- 创建分区表
CREATE TABLE test_index_table_168 (c_int INT) PARTITION BY RANGE(c_int);
CREATE TABLE test_index_table_168_p1 PARTITION OF test_index_table_168 FOR VALUES FROM (0) TO (100);
CREATE TABLE test_index_table_168_p2 PARTITION OF test_index_table_168 FOR VALUES FROM (100) TO (1000);
CREATE TABLE test_index_table_168_p3 PARTITION OF test_index_table_168 FOR VALUES FROM (1000) TO (5000);
CREATE TABLE test_index_table_168_p4 PARTITION OF test_index_table_168 FOR VALUES FROM (5000) TO (10001);

-- 插入数据
INSERT INTO test_index_table_168 VALUES (0), (1), (2);

-- 删除索引（如果存在）
DROP INDEX IF EXISTS index_168_01_p1;
DROP INDEX IF EXISTS index_168_01_p2;
DROP INDEX IF EXISTS index_168_01_p3;
DROP INDEX IF EXISTS index_168_01_p4;

-- 为每个分区单独创建索引
CREATE INDEX index_168_01_p1 ON test_index_table_168_p1 (c_int);
CREATE INDEX index_168_01_p2 ON test_index_table_168_p2 (c_int);
CREATE INDEX index_168_01_p3 ON test_index_table_168_p3 (c_int);
CREATE INDEX index_168_01_p4 ON test_index_table_168_p4 (c_int);

--创建触发器函数
CREATE OR REPLACE FUNCTION index_fun_168_01() RETURNS TRIGGER AS
$$
DECLARE
BEGIN
    EXECUTE 'DROP INDEX IF EXISTS index_168_01_p4';
    EXECUTE 'DROP INDEX IF EXISTS index_168_01_p3';
    EXECUTE 'DROP INDEX IF EXISTS index_168_01_p2';
    RETURN NULL;
END;
$$ LANGUAGE plpgsql;

drop TRIGGER if exists index_trigger_168_01 on test_index_table_168 cascade;
CREATE TRIGGER index_trigger_168_01
    BEFORE UPDATE ON test_index_table_168
    FOR EACH ROW
    EXECUTE FUNCTION index_fun_168_01();

--调用触发器
select relname from pg_class where relname like 'index_168%' order by relname;
UPDATE  test_index_table_168 set c_int=4 where c_int=0;
select relname from pg_class where relname like 'index_168%' order by relname;

--清理环境
drop table test_index_table_168 cascade;
drop function if exists index_fun_168_01;
