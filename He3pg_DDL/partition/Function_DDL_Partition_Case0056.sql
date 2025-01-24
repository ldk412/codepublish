-- @owner: guochongtao
-- @testpoint: 检测是否支持表中建立、更新、删除外键 行存 列存 内存表:success

-- 删除表（如果存在）
DROP TABLE IF EXISTS pstudent_table_01 CASCADE;
DROP TABLE IF EXISTS pclass_table_01 CASCADE;
DROP TABLE IF EXISTS pteacher_table_01 CASCADE;

-- 创建 pclass_table_01 分区表
CREATE TABLE pclass_table_01 (
    c_date TIMESTAMP PRIMARY KEY,
    c_name VARCHAR NOT NULL
)
PARTITION BY RANGE (c_date);

-- 创建 pclass_table_01 的分区
CREATE TABLE pclass_table_01_part1 PARTITION OF pclass_table_01
FOR VALUES FROM (MINVALUE) TO ('1990-01-01 00:00:00');

-- 创建 pteacher_table_01 分区表
CREATE TABLE pteacher_table_01 (
    t_date TIMESTAMP PRIMARY KEY,
    t_name VARCHAR NOT NULL
)
PARTITION BY RANGE (t_date);

-- 创建 pteacher_table_01 的分区
CREATE TABLE pteacher_table_01_part1 PARTITION OF pteacher_table_01
FOR VALUES FROM (MINVALUE) TO ('1990-01-01 00:00:00');

-- 创建 pstudent_table_01 分区表
CREATE TABLE pstudent_table_01 (
    s_date TIMESTAMP PRIMARY KEY,
    s_name VARCHAR NOT NULL,
    c_date TIMESTAMP,
    t_date TIMESTAMP,
    FOREIGN KEY (c_date) REFERENCES pclass_table_01 (c_date)
)
PARTITION BY RANGE (s_date);

-- 创建 pstudent_table_01 的分区
CREATE TABLE pstudent_table_01_part1 PARTITION OF pstudent_table_01
FOR VALUES FROM (MINVALUE) TO ('1990-01-01 00:00:00');

-- 添加外键约束
ALTER TABLE pstudent_table_01 ADD CONSTRAINT fk_student_tid FOREIGN KEY (t_date) REFERENCES pteacher_table_01 (t_date);

-- 删除外键约束
ALTER TABLE pstudent_table_01 DROP CONSTRAINT fk_student_tid;
ALTER TABLE pstudent_table_01 DROP CONSTRAINT pstudent_table_01_c_date_fkey;

-- 删除表
DROP TABLE IF EXISTS pclass_table_01 CASCADE;
DROP TABLE IF EXISTS pteacher_table_01 CASCADE;
DROP TABLE IF EXISTS pstudent_table_01 CASCADE;