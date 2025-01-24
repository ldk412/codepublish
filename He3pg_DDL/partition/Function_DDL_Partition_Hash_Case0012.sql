-- @owner: guochongtao
-- @testpoint: hash分区表，不支持的功能切割分区，合理报错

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

-- 尝试切割分区，合理报错
ALTER TABLE partition_hash_tab SPLIT PARTITION p2 INTO (
    PARTITION q1 START (15) END (25) EVERY (5)
);

-- 清理环境
DROP TABLE partition_hash_tab CASCADE;