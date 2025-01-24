-- @owner: guochongtao
-- @testpoint: 测试A表主键多个字段对应B表多个字段主键：合理报错
--建立外键表
-- 删除表（如果存在）
DROP TABLE IF EXISTS pteacher_table_06 CASCADE;
DROP TABLE IF EXISTS pstudent_table_06 CASCADE;

-- 创建 pteacher_table_06 分区表
CREATE TABLE pteacher_table_06 (
    t_date TIMESTAMP,
    t_day TIMESTAMP,
    t_name VARCHAR NOT NULL,
    PRIMARY KEY (t_date, t_day)
)
PARTITION BY RANGE (t_date);

-- 创建 pteacher_table_06 的分区
CREATE TABLE pteacher_table_06_part1 PARTITION OF pteacher_table_06
FOR VALUES FROM (MINVALUE) TO ('1990-02-02 00:00:00');

CREATE TABLE pteacher_table_06_part2 PARTITION OF pteacher_table_06
FOR VALUES FROM ('1990-02-02 00:00:00') TO (MAXVALUE);

-- 创建 pstudent_table_06 分区表
CREATE TABLE pstudent_table_06 (
    s_date TIMESTAMP PRIMARY KEY,
    s_name VARCHAR NOT NULL,
    t_date TIMESTAMP,
    t_day TIMESTAMP,
    CONSTRAINT FK_pstudent_table_06_1 FOREIGN KEY (t_date, t_day) REFERENCES pteacher_table_06 (t_date, t_day) ON UPDATE CASCADE ON DELETE SET NULL
)
PARTITION BY RANGE (s_date);

-- 创建 pstudent_table_06 的分区
CREATE TABLE pstudent_table_06_part1 PARTITION OF pstudent_table_06
FOR VALUES FROM (MINVALUE) TO ('1990-02-02 00:00:00');

CREATE TABLE pstudent_table_06_part2 PARTITION OF pstudent_table_06
FOR VALUES FROM ('1990-02-02 00:00:00') TO (MAXVALUE);

-- 插入数据
INSERT INTO pteacher_table_06 VALUES (DATE '2020-09-01', DATE '2020-09-01', '张老师');
INSERT INTO pteacher_table_06 VALUES (DATE '2020-09-02', DATE '2020-09-02', '李老师');
INSERT INTO pteacher_table_06 VALUES (DATE '2020-09-03', DATE '2020-09-03', '陈老师');

-- 测试插入情况，只有主键全部字段都存在才能成功插入
INSERT INTO pstudent_table_06 VALUES (DATE '2020-09-01', '王二', DATE '2020-09-01', DATE '2020-09-01');
INSERT INTO pstudent_table_06 VALUES (DATE '2020-09-02', '张三', DATE '2020-09-02', DATE '2020-09-02');
INSERT INTO pstudent_table_06 VALUES (DATE '2020-09-03', '吴五', DATE '2020-09-03', NULL);

-- 查询数据
SELECT * FROM pstudent_table_06;

-- 外键约束中加入 MATCH FULL 限制
DELETE FROM pstudent_table_06 WHERE s_date = DATE '2020-09-03';
ALTER TABLE pstudent_table_06 DROP CONSTRAINT FK_pstudent_table_06_1;
ALTER TABLE pstudent_table_06 ADD CONSTRAINT FK_pstudent_table_06_2 FOREIGN KEY (t_date, t_day) REFERENCES pteacher_table_06 (t_date, t_day) MATCH FULL ON UPDATE CASCADE ON DELETE SET NULL;

-- 以下插入应当执行失败
INSERT INTO pstudent_table_06 VALUES (DATE '2020-09-04', '陈一', DATE '2020-09-02', DATE '2020-09-03');
INSERT INTO pstudent_table_06 VALUES (DATE '2020-09-05', '李四', DATE '2020-09-03', NULL);

-- 测试 UPDATE 和 DELETE 情况
SELECT * FROM pstudent_table_06;
UPDATE pteacher_table_06 SET t_date = DATE '2020-09-09' WHERE t_date = DATE '2020-09-01';
SELECT * FROM pstudent_table_06;
DELETE FROM pteacher_table_06 WHERE t_day = DATE '2020-09-01';
SELECT * FROM pstudent_table_06;

-- 清理数据
DROP TABLE IF EXISTS pstudent_table_06 CASCADE;
DROP TABLE IF EXISTS pteacher_table_06 CASCADE;