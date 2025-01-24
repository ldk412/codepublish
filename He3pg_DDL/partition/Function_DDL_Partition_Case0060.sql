-- @owner: guochongtao
-- @testpoint: 测试A表外键对应A表主键:success
--建立外键表
-- 删除表（如果存在）
DROP TABLE IF EXISTS pstudent_table_05 CASCADE;

-- 创建 pstudent_table_05 分区表
CREATE TABLE pstudent_table_05 (
    s_date TIMESTAMP PRIMARY KEY,
    s_name VARCHAR NOT NULL,
    m_date TIMESTAMP REFERENCES pstudent_table_05 (s_date) ON UPDATE CASCADE ON DELETE SET NULL
)
PARTITION BY RANGE (s_date);

-- 创建 pstudent_table_05 的分区
CREATE TABLE pstudent_table_05_part1 PARTITION OF pstudent_table_05
FOR VALUES FROM (MINVALUE) TO ('1990-02-02 00:00:00');

CREATE TABLE pstudent_table_05_part2 PARTITION OF pstudent_table_05
FOR VALUES FROM ('1990-02-02 00:00:00') TO ('2030-01-01 00:00:00');

-- 添加数据
INSERT INTO pstudent_table_05 VALUES (DATE '2020-09-01', '张三', DATE '2020-09-01');
INSERT INTO pstudent_table_05 VALUES (DATE '2020-09-02', '李四', DATE '2020-09-02');
INSERT INTO pstudent_table_05 VALUES (DATE '2020-09-03', '王二', DATE '2020-09-03');

-- 查询数据
SELECT * FROM pstudent_table_05;

-- 测试 UPDATE CASCADE
UPDATE pstudent_table_05 SET s_date = DATE '2020-09-09' WHERE s_date = DATE '2020-09-01';
SELECT * FROM pstudent_table_05;

-- 测试 DELETE SET NULL
DELETE FROM pstudent_table_05 WHERE s_date = DATE '2020-09-02';
SELECT * FROM pstudent_table_05;

-- 清理数据
DROP TABLE IF EXISTS pstudent_table_05 CASCADE;
