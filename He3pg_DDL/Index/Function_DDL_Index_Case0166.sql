-- @owner: linruichao
-- @testpoint: 函数：索引的增删改

-- 删除函数（如果存在）
DROP FUNCTION IF EXISTS fun_166();

-- 创建函数
CREATE OR REPLACE FUNCTION fun_166()
    RETURNS INT AS $$
DECLARE
    b INT := 1;
BEGIN
    -- 删除表（如果存在）
    DROP TABLE IF EXISTS test_index_table_166 CASCADE;

    -- 创建分区表
    CREATE TABLE test_index_table_166 (c_int INT) PARTITION BY RANGE(c_int);
    CREATE TABLE test_index_table_166_p1 PARTITION OF test_index_table_166 FOR VALUES FROM (MINVALUE) TO (100);
    CREATE TABLE test_index_table_166_p2 PARTITION OF test_index_table_166 FOR VALUES FROM (100) TO (1000);
    CREATE TABLE test_index_table_166_p3 PARTITION OF test_index_table_166 FOR VALUES FROM (1000) TO (5000);
    CREATE TABLE test_index_table_166_p4 PARTITION OF test_index_table_166 FOR VALUES FROM (5000) TO (10001);

    -- 删除索引（如果存在）
    DROP INDEX IF EXISTS index_166_01_p1;
    DROP INDEX IF EXISTS index_166_01_p2;
    DROP INDEX IF EXISTS index_166_01_p3;
    DROP INDEX IF EXISTS index_166_01_p4;

    -- 为每个分区单独创建索引
    CREATE INDEX index_166_01_p1 ON test_index_table_166_p1 (c_int);
    CREATE INDEX index_166_01_p2 ON test_index_table_166_p2 (c_int);
    CREATE INDEX index_166_01_p3 ON test_index_table_166_p3 (c_int);
    CREATE INDEX index_166_01_p4 ON test_index_table_166_p4 (c_int);

    -- 删除表
    DROP TABLE test_index_table_166 CASCADE;

    -- 返回值
    RETURN b;
END;
$$ LANGUAGE plpgsql;

-- 调用函数
SELECT fun_166();

-- 删除函数
DROP FUNCTION IF EXISTS fun_166();