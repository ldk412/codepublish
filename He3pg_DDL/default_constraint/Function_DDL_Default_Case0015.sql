-- @owner: lvweijie
-- @testpoint: 建分区表char类型，默认1024个字符，成功

-- 删除已存在的表（如果存在）
DROP TABLE IF EXISTS tbl_04;

-- 创建主表
CREATE TABLE tbl_04 (
    id integer,
    c_varchar char(1025) NOT NULL DEFAULT 'aaaaaaadddsfdsfdsfdfsfdsffffffffffffffffffssssdsdsadsdddddddddddsdsdsdsdaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaadddsfdsfdsfdfsfdsffffffffffffffffffssssdsdsadsdddddddddddsdsdsdsdaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaadddsfdsfdsfdfsfdsffffffffffffffffffssssdsdsadsdddddddddddsdsdsdsdaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaadddsfdsfdsfdfsfdsffffffffffffffffffssssdsdsadsdddddddddddsdsdsdsdaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaadddsfdsfdsfdfsfdsffffffffffffffffffssssdsdsadsdddddddddddsdsdsdsdaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaadddsfdsfdsfdfsfdsffffffffffffffffffssssdsdsadsdddddddddddsdsdsdsdaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaadddsfdsfdsfdfsfdsffffffffffffffffffssssdsdsadsdddddddddddsdsdsdsdaaaabc12'
) PARTITION BY RANGE (id);

-- 创建分区表 part1
CREATE TABLE part1 PARTITION OF tbl_04
    FOR VALUES FROM (MINVALUE) TO (10);

-- 创建分区表 part
CREATE TABLE part PARTITION OF tbl_04
    FOR VALUES FROM (10) TO (100);

-- 创建分区表 part3
CREATE TABLE part3 PARTITION OF tbl_04
    FOR VALUES FROM (100) TO (1000);

-- 创建分区表 part4
CREATE TABLE part4 PARTITION OF tbl_04
    FOR VALUES FROM (1000) TO (MAXVALUE);

-- 插入数据，使用默认值
INSERT INTO tbl_04 VALUES (1, DEFAULT);

-- 查询表中的数据
SELECT * FROM tbl_04;

-- 删除表
DROP TABLE tbl_04;