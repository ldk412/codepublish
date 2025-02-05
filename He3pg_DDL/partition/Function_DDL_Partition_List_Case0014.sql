-- @owner: guochongtao
-- @testpoint: list分区表，切割分区

--创建list分区表
DROP TABLE IF EXISTS partition_list_tab;

CREATE TABLE partition_list_tab (
    p_id   INT,
    p_name VARCHAR,
    p_age  INT
)
PARTITION BY LIST (p_id);

-- 创建具体的分区
CREATE TABLE partition_list_tab_p1 PARTITION OF partition_list_tab
FOR VALUES IN (10);

CREATE TABLE partition_list_tab_p2 PARTITION OF partition_list_tab
FOR VALUES IN (20);

CREATE TABLE partition_list_tab_p3 PARTITION OF partition_list_tab
FOR VALUES IN (30);

-- 插入测试数据
INSERT INTO partition_list_tab VALUES (10, 'Alice', 25);
INSERT INTO partition_list_tab VALUES (20, 'Bob', 30);
INSERT INTO partition_list_tab VALUES (30, 'Charlie', 35);

-- 创建新的分区
CREATE TABLE partition_list_tab_q1 PARTITION OF partition_list_tab
FOR VALUES IN (15);

CREATE TABLE partition_list_tab_q2 PARTITION OF partition_list_tab
FOR VALUES IN (25);

-- 将原分区 p2 的数据移动到新的分区 q1 和 q2
INSERT INTO partition_list_tab_q1
SELECT * FROM partition_list_tab_p2
WHERE p_id = 15;

INSERT INTO partition_list_tab_q2
SELECT * FROM partition_list_tab_p2
WHERE p_id = 25;

-- 删除原分区 p2 的数据
DELETE FROM partition_list_tab_p2;

-- 清理环境
DROP TABLE IF EXISTS partition_list_tab;