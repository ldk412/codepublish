-- @owner: guochongtao
-- @testpoint: 推迟检查约束，在commit时合理报错
--建立外键表，加入推迟检查约束

-- 删除表（如果存在）
DROP TABLE IF EXISTS pstudent_table_03 CASCADE;
DROP TABLE IF EXISTS pteacher_table_03 CASCADE;

-- 创建 pteacher_table_03 分区表
CREATE TABLE pteacher_table_03 (
    t_date TIMESTAMP PRIMARY KEY,
    t_name VARCHAR NOT NULL
)
PARTITION BY RANGE (t_date);

-- 创建 pteacher_table_03 的分区
CREATE TABLE pteacher_table_03_part1 PARTITION OF pteacher_table_03
FOR VALUES FROM (MINVALUE) TO ('1990-02-02 00:00:00');

CREATE TABLE pteacher_table_03_part2 PARTITION OF pteacher_table_03
FOR VALUES FROM ('1990-02-02 00:00:00') TO (MAXVALUE);

-- 创建 pstudent_table_03 分区表
CREATE TABLE pstudent_table_03 (
    s_date TIMESTAMP,
    s_name VARCHAR NOT NULL,
    t_date TIMESTAMP REFERENCES pteacher_table_03 (t_date) DEFERRABLE INITIALLY DEFERRED
)
PARTITION BY RANGE (s_date);

-- 创建 pstudent_table_03 的分区
CREATE TABLE pstudent_table_03_part1 PARTITION OF pstudent_table_03
FOR VALUES FROM (MINVALUE) TO ('1990-02-02 00:00:00');

CREATE TABLE pstudent_table_03_part2 PARTITION OF pstudent_table_03
FOR VALUES FROM ('1990-02-02 00:00:00') TO (MAXVALUE);


-- 添加数据
INSERT INTO pteacher_table_03 VALUES (DATE '2020-09-01', '李老师');
INSERT INTO pstudent_table_03 VALUES (DATE '2020-09-01', '张三', DATE '2020-09-01');

-- 测试推迟检查约束，应当在 commit 时报错
START TRANSACTION;
INSERT INTO pstudent_table_03 VALUES (DATE '2020-09-04', '李四', DATE '2020-09-04');
UPDATE pstudent_table_03 SET s_date = DATE '2020-09-09';
COMMIT;

-- 查询数据
SELECT * FROM pstudent_table_03;

-- 删除表
DROP TABLE IF EXISTS pstudent_table_03 CASCADE;
DROP TABLE IF EXISTS pteacher_table_03 CASCADE;

