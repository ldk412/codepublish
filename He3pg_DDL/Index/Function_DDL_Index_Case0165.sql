-- @owner: linruichao
-- @testpoint: 存储过程：索引的增删改

-- 删除存储过程（如果存在）
DROP PROCEDURE IF EXISTS PEOC_165;
CREATE OR REPLACE PROCEDURE PEOC_165()
AS
$$
BEGIN
    -- 删除表（如果存在）
    DROP TABLE IF EXISTS test_index_table_165 CASCADE;

    -- 创建分区表
    CREATE TABLE test_index_table_165 (c_int INT) PARTITION BY RANGE(c_int);
    CREATE TABLE test_index_table_165_p1 PARTITION OF test_index_table_165 FOR VALUES FROM (MINVALUE) TO (100);
    CREATE TABLE test_index_table_165_p2 PARTITION OF test_index_table_165 FOR VALUES FROM (100) TO (1000);
    CREATE TABLE test_index_table_165_p3 PARTITION OF test_index_table_165 FOR VALUES FROM (1000) TO (5000);
    CREATE TABLE test_index_table_165_p4 PARTITION OF test_index_table_165 FOR VALUES FROM (5000) TO (10001);

    -- 删除索引（如果存在）
    DROP INDEX IF EXISTS index_165_01_p1;
    DROP INDEX IF EXISTS index_165_01_p2;
    DROP INDEX IF EXISTS index_165_01_p3;
    DROP INDEX IF EXISTS index_165_01_p4;

    -- 为每个分区单独创建索引
    CREATE INDEX index_165_01_p1 ON test_index_table_165_p1 (c_int);
    CREATE INDEX index_165_01_p2 ON test_index_table_165_p2 (c_int);
    CREATE INDEX index_165_01_p3 ON test_index_table_165_p3 (c_int);
    CREATE INDEX index_165_01_p4 ON test_index_table_165_p4 (c_int);

    -- 重命名索引
    ALTER INDEX index_165_01_p1 RENAME TO index_165_02_p1;
    ALTER INDEX index_165_01_p2 RENAME TO index_165_02_p2;
    ALTER INDEX index_165_01_p3 RENAME TO index_165_02_p3;
    ALTER INDEX index_165_01_p4 RENAME TO index_165_02_p4;

    -- 使分区索引不可用（通过删除索引）
    DROP INDEX index_165_02_p1;
    DROP INDEX index_165_02_p2;
    DROP INDEX index_165_02_p3;
    DROP INDEX index_165_02_p4;

    -- 重新创建索引
    CREATE INDEX index_165_02_p1 ON test_index_table_165_p1 (c_int);
    CREATE INDEX index_165_02_p2 ON test_index_table_165_p2 (c_int);
    CREATE INDEX index_165_02_p3 ON test_index_table_165_p3 (c_int);
    CREATE INDEX index_165_02_p4 ON test_index_table_165_p4 (c_int);

    -- 删除表
    DROP TABLE test_index_table_165 CASCADE;
END;
$$ LANGUAGE plpgsql;

-- 调用存储过程
CALL PEOC_165();

-- 删除存储过程
DROP PROCEDURE IF EXISTS PEOC_165;