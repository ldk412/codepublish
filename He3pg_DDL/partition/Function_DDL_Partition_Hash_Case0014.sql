-- @owner: guochongtao
-- @testpoint: hash分区表，重命名分区名

--创建hash分区表
DROP TABLE IF EXISTS partition_hash_tab;

CREATE TABLE partition_hash_tab (
    p_id INT,
    p_name VARCHAR,
    p_age INT
)
PARTITION BY HASH (p_id);

-- 创建具体的分区
CREATE TABLE partition_hash_tab_p1 PARTITION OF partition_hash_tab
FOR VALUES WITH (MODULUS 3, REMAINDER 0);

CREATE TABLE partition_hash_tab_p2 PARTITION OF partition_hash_tab
FOR VALUES WITH (MODULUS 3, REMAINDER 1);

CREATE TABLE partition_hash_tab_p3 PARTITION OF partition_hash_tab
FOR VALUES WITH (MODULUS 3, REMAINDER 2);

-- 查询分区名
SELECT relname 
FROM pg_class 
WHERE relkind = 'r' AND relname LIKE 'partition_hash_tab_p%'
ORDER BY relname;

-- 重命名分区名
ALTER TABLE partition_hash_tab_p2 RENAME TO partition_hash_tab_p2_new;

-- 再次查询分区名是否被重命名
SELECT relname 
FROM pg_class 
WHERE relkind = 'r' AND relname LIKE 'partition_hash_tab_p%'
ORDER BY relname;

-- 清理环境
DROP TABLE partition_hash_tab CASCADE;