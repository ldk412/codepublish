-- @owner: guochongtao
-- @testpoint: 创建普通list分区表，结合视图

-- 创建 list 分区表
DROP TABLE IF EXISTS partition_list_tab;
CREATE TABLE partition_list_tab (
    p_id INT,
    p_name VARCHAR,
    p_age INT
)
PARTITION BY LIST (p_id);

-- 创建具体的分区
CREATE TABLE partition_list_tab_p0 PARTITION OF partition_list_tab
FOR VALUES IN (0);

CREATE TABLE partition_list_tab_p1 PARTITION OF partition_list_tab
FOR VALUES IN (10);

CREATE TABLE partition_list_tab_p2 PARTITION OF partition_list_tab
FOR VALUES IN (20);

CREATE TABLE partition_list_tab_p3 PARTITION OF partition_list_tab
FOR VALUES IN (30);

CREATE TABLE partition_list_tab_p4 PARTITION OF partition_list_tab
FOR VALUES IN (40);

-- 创建视图
DROP VIEW IF EXISTS partition_view;
CREATE VIEW partition_view AS
SELECT * FROM partition_list_tab WHERE p_id != 20;

-- 向分区表中插入数据
CREATE OR REPLACE PROCEDURE insert_partition_list()
LANGUAGE plpgsql
AS $$
DECLARE
    insert_str TEXT;
BEGIN
    FOR i IN 0..5 LOOP
        insert_str := 'INSERT INTO partition_list_tab (p_id, p_name, p_age) VALUES (10, ''Alice'', 25), (20, ''Bob'', 30), (30, ''Charlie'', 35);';
        EXECUTE insert_str;
    END LOOP;
END;
$$;
/
-- 调用存储过程
CALL insert_partition_list();

-- 查看视图中的数据
SELECT * FROM partition_view ORDER BY p_id ASC;

-- 清理环境
DROP VIEW IF EXISTS partition_view;
DROP TABLE IF EXISTS partition_list_tab;
DROP PROCEDURE IF EXISTS insert_partition_list;