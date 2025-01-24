-- @owner: guochongtao
-- @testpoint: 检测A表主键对应B表多个外键
--建立外键表
-- 删除表（如果存在）
DROP TABLE IF EXISTS pteacher_table_04 CASCADE;
DROP TABLE IF EXISTS pstudent_table_04 CASCADE;

-- 创建 pteacher_table_04 分区表
CREATE TABLE pteacher_table_04 (
    t_date TIMESTAMP PRIMARY KEY,
    t_name VARCHAR NOT NULL
)
PARTITION BY RANGE (t_date);

-- 创建 pteacher_table_04 的分区
CREATE TABLE pteacher_table_04_part1 PARTITION OF pteacher_table_04
FOR VALUES FROM (MINVALUE) TO ('1990-02-02 00:00:00');

CREATE TABLE pteacher_table_04_part2 PARTITION OF pteacher_table_04
FOR VALUES FROM ('1990-02-02 00:00:00') TO (MAXVALUE);

-- 创建 pstudent_table_04 分区表
CREATE TABLE pstudent_table_04 (
    s_date TIMESTAMP,
    s_name VARCHAR NOT NULL,
    yuwen_t_date TIMESTAMP REFERENCES pteacher_table_04 (t_date) ON UPDATE CASCADE ON DELETE SET NULL,
    shuxue_t_date TIMESTAMP REFERENCES pteacher_table_04 (t_date) ON UPDATE CASCADE ON DELETE SET NULL,
    yingyu_t_date TIMESTAMP REFERENCES pteacher_table_04 (t_date) ON UPDATE CASCADE ON DELETE SET NULL
)
PARTITION BY RANGE (s_date);

-- 创建 pstudent_table_04 的分区
CREATE TABLE pstudent_table_04_part1 PARTITION OF pstudent_table_04
FOR VALUES FROM (MINVALUE) TO ('1990-02-02 00:00:00');

CREATE TABLE pstudent_table_04_part2 PARTITION OF pstudent_table_04
FOR VALUES FROM ('1990-02-02 00:00:00') TO (MAXVALUE);

-- 添加数据
INSERT INTO pteacher_table_04 VALUES (DATE '2020-09-01', '李老师');
INSERT INTO pteacher_table_04 VALUES (DATE '2020-09-02', '陈老师');
INSERT INTO pteacher_table_04 VALUES (DATE '2020-09-03', '张老师');

INSERT INTO pstudent_table_04 VALUES (DATE '2020-09-01', '张三', DATE '2020-09-01', NULL, NULL);
INSERT INTO pstudent_table_04 VALUES (DATE '2020-09-02', '李四', DATE '2020-09-02', DATE '2020-09-02', NULL);
INSERT INTO pstudent_table_04 VALUES (DATE '2020-09-03', '王二', DATE '2020-09-03', DATE '2020-09-03', DATE '2020-09-03');

-- 查询数据
SELECT * FROM pstudent_table_04;

-- 测试 UPDATE CASCADE
UPDATE pteacher_table_04 SET t_date = DATE '2020-09-09' WHERE t_date = DATE '2020-09-03';
SELECT * FROM pstudent_table_04;

-- 测试 DELETE SET NULL
DELETE FROM pteacher_table_04 WHERE t_date = DATE '2020-09-03';
SELECT * FROM pstudent_table_04;

-- 清理数据
DROP TABLE IF EXISTS pteacher_table_04 CASCADE;
DROP TABLE IF EXISTS pstudent_table_04 CASCADE;
