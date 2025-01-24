-- @owner: guochongtao
-- @testpoint: 创建普通hash分区表，结合视图

-- 创建 hash 分区表
DROP TABLE IF EXISTS partition_hash_tab;
CREATE TABLE partition_hash_tab (
    p_id INT,
    p_name VARCHAR,
    p_age INT
)
PARTITION BY HASH (p_id);

-- 创建具体的分区
CREATE TABLE partition_hash_tab_p0 PARTITION OF partition_hash_tab
FOR VALUES WITH (MODULUS 5, REMAINDER 0);

CREATE TABLE partition_hash_tab_p1 PARTITION OF partition_hash_tab
FOR VALUES WITH (MODULUS 5, REMAINDER 1);

CREATE TABLE partition_hash_tab_p2 PARTITION OF partition_hash_tab
FOR VALUES WITH (MODULUS 5, REMAINDER 2);

CREATE TABLE partition_hash_tab_p3 PARTITION OF partition_hash_tab
FOR VALUES WITH (MODULUS 5, REMAINDER 3);

CREATE TABLE partition_hash_tab_p4 PARTITION OF partition_hash_tab
FOR VALUES WITH (MODULUS 5, REMAINDER 4);

-- 创建视图
DROP VIEW IF EXISTS partition_view;
CREATE VIEW partition_view AS
SELECT * FROM partition_hash_tab WHERE p_id != 20;

-- 向分区表中插入数据
CREATE OR REPLACE PROCEDURE insert_partition_hash()
LANGUAGE plpgsql
AS $$
BEGIN
    FOR i IN 0..5 LOOP
        INSERT INTO partition_hash_tab (p_id, p_name, p_age) VALUES (10, 'Alice', 25);
        INSERT INTO partition_hash_tab (p_id, p_name, p_age) VALUES (20, 'Bob', 30);
        INSERT INTO partition_hash_tab (p_id, p_name, p_age) VALUES (30, 'Charlie', 35);
    END LOOP;
END $$;
/
-- 调用存储过程
CALL insert_partition_hash();

-- 查看视图中的数据
SELECT * FROM partition_view;

-- 清理环境
DROP VIEW partition_view;
DROP TABLE partition_hash_tab CASCADE;
DROP PROCEDURE IF EXISTS insert_partition_hash;