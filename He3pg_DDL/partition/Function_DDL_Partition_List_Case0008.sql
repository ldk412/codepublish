-- @owner: guochongtao
-- @testpoint: 创建普通list分区表，验证分区个数，在合理范围内

-- 分区个数小于64
DROP TABLE IF EXISTS partition_list_tab01;
CREATE TABLE partition_list_tab01 (
    p_id INT,
    p_name VARCHAR,
    p_age INT
)
PARTITION BY LIST (p_id);

-- 创建具体的分区
CREATE TABLE partition_list_tab01_part1 PARTITION OF partition_list_tab01
FOR VALUES IN (10, 20, 30);

CREATE TABLE partition_list_tab01_part2 PARTITION OF partition_list_tab01
FOR VALUES IN (40, 50, 60);

CREATE TABLE partition_list_tab01_part3 PARTITION OF partition_list_tab01
FOR VALUES IN (70, 80, 90);

-- 分区个数等于64
DROP TABLE IF EXISTS partition_list_tab02;
CREATE TABLE partition_list_tab02 (
    p_id INT,
    p_name VARCHAR,
    p_age INT
)
PARTITION BY LIST (p_id);

-- 创建存储过程，动态添加分区
CREATE OR REPLACE PROCEDURE add_partition_list()
LANGUAGE plpgsql
AS $$
DECLARE
    i INT;
BEGIN
    FOR i IN 1..63 LOOP
        EXECUTE format('CREATE TABLE partition_list_tab02_p%s PARTITION OF partition_list_tab02 FOR VALUES IN (%s);', i, i);
    END LOOP;
END;
$$;
/

-- 调用存储过程
CALL add_partition_list();

-- 查看分区个数是否等于64
SELECT COUNT(*) 
FROM pg_inherits 
WHERE inhrelid IN (
    SELECT oid 
    FROM pg_class 
    WHERE relname = 'partition_list_tab02'
);

-- 清理环境
DROP TABLE IF EXISTS partition_list_tab01;
DROP TABLE IF EXISTS partition_list_tab02;
DROP PROCEDURE IF EXISTS add_partition_list;