-- @owner: guochongtao
-- @testpoint: 检测是否支持不同约束等级下的外键操作：合理报错
--行存

-- 删除表（如果存在）
DROP TABLE IF EXISTS pstudent_table_02 CASCADE;
DROP TABLE IF EXISTS pclass_table_02 CASCADE;
DROP TABLE IF EXISTS pteacher_table_02 CASCADE;

-- 创建 pclass_table_02 分区表
CREATE TABLE pclass_table_02 (
    c_date TIMESTAMP PRIMARY KEY,
    c_name VARCHAR NOT NULL
)
PARTITION BY RANGE (c_date);

-- 创建 pclass_table_02 的分区
CREATE TABLE pclass_table_02_part1 PARTITION OF pclass_table_02
FOR VALUES FROM (MINVALUE) TO ('1990-02-02 00:00:00');
CREATE TABLE pclass_table_02_part2 PARTITION OF pclass_table_02
FOR VALUES FROM ('1990-02-02 00:00:00') TO (MAXVALUE);

-- 创建 pteacher_table_02 分区表
CREATE TABLE pteacher_table_02 (
    t_date TIMESTAMP PRIMARY KEY,
    t_name VARCHAR NOT NULL
)
PARTITION BY RANGE (t_date);

-- 创建 pteacher_table_02 的分区
CREATE TABLE pteacher_table_02_part1 PARTITION OF pteacher_table_02
FOR VALUES FROM (MINVALUE) TO ('1990-02-02 00:00:00');

CREATE TABLE pteacher_table_02_part2 PARTITION OF pteacher_table_02
FOR VALUES FROM ('1990-02-02 00:00:00') TO (MAXVALUE);

-- 创建 pstudent_table_02 分区表
CREATE TABLE pstudent_table_02 (
    s_date TIMESTAMP PRIMARY KEY,
    s_name VARCHAR NOT NULL,
    c_date TIMESTAMP,
    t_date TIMESTAMP,
    FOREIGN KEY (c_date) REFERENCES pclass_table_02 (c_date)
)
PARTITION BY RANGE (s_date);

-- 创建 pstudent_table_02 的分区
CREATE TABLE pstudent_table_02_part1 PARTITION OF pstudent_table_02
FOR VALUES FROM (MINVALUE) TO ('1990-02-02 00:00:00');

CREATE TABLE pstudent_table_02_part2 PARTITION OF pstudent_table_02
FOR VALUES FROM ('1990-02-02 00:00:00') TO (MAXVALUE);


-- 添加数据
INSERT INTO pclass_table_02 VALUES (DATE '2020-09-01', '1年1班');
INSERT INTO pclass_table_02 VALUES (DATE '2020-09-02', '1年2班');
INSERT INTO pclass_table_02 VALUES (DATE '2020-09-03', '1年3班');
INSERT INTO pclass_table_02 VALUES (DATE '2020-09-04', '1年4班');

INSERT INTO pteacher_table_02 VALUES (DATE '2020-09-01', '李老师');
INSERT INTO pteacher_table_02 VALUES (DATE '2020-09-02', '张老师');
INSERT INTO pteacher_table_02 VALUES (DATE '2020-09-03', '陈老师');
INSERT INTO pteacher_table_02 VALUES (DATE '2020-09-04', '杨老师');

INSERT INTO pstudent_table_02 VALUES (DATE '2020-09-01', '张三', DATE '2020-09-01', DATE '2020-09-01');
INSERT INTO pstudent_table_02 VALUES (DATE '2020-09-02', '李四', DATE '2020-09-02', DATE '2020-09-02');
INSERT INTO pstudent_table_02 VALUES (DATE '2020-09-03', '王二', DATE '2020-09-03', DATE '2020-09-03');
INSERT INTO pstudent_table_02 VALUES (DATE '2020-09-04', '李明', DATE '2020-09-04', DATE '2020-09-04');

-- 增加外键约束
ALTER TABLE pstudent_table_02 ADD CONSTRAINT fk_student_tid FOREIGN KEY (t_date)
REFERENCES pteacher_table_02 (t_date) ON DELETE SET NULL ON UPDATE NO ACTION;

ALTER TABLE pstudent_table_02 ADD CONSTRAINT fk_student_cid FOREIGN KEY (c_date)
REFERENCES pclass_table_02 (c_date) ON DELETE CASCADE ON UPDATE RESTRICT;

-- 查看 PG_CONSTRAINT 表中情况
SELECT conname, convalidated, confupdtype, confdeltype, confmatchtype
FROM pg_constraint WHERE conname IN ('fk_student_tid', 'fk_student_cid');

-- 测试 delete SET NULL
SELECT * FROM pstudent_table_02;
DELETE FROM pteacher_table_02 WHERE t_date = DATE '2020-09-04';
SELECT * FROM pstudent_table_02;

-- 测试 delete CASCADE
DELETE FROM pclass_table_02 WHERE c_date = DATE '2020-09-04';
SELECT * FROM pstudent_table_02;

-- 测试 update & NO ACTION
UPDATE pteacher_table_02 SET t_date = DATE '2020-09-09' WHERE t_date = DATE '2020-09-04';
SELECT * FROM pstudent_table_02;

-- 测试 update & RESTRICT ：合理报错
UPDATE pclass_table_02 SET c_date = DATE '2020-09-09' WHERE c_date = DATE '2020-09-04';
SELECT * FROM pstudent_table_02;

-- 外键约束更新
ALTER TABLE pstudent_table_02 DROP CONSTRAINT fk_student_cid;
ALTER TABLE pstudent_table_02 DROP CONSTRAINT fk_student_tid;

ALTER TABLE pstudent_table_02 ADD CONSTRAINT fk_pstudent_table_02_tdate FOREIGN KEY (t_date)
REFERENCES pteacher_table_02 (t_date) ON DELETE NO ACTION ON UPDATE CASCADE;

ALTER TABLE pstudent_table_02 ADD CONSTRAINT fk_pstudent_table_02_cdate FOREIGN KEY (c_date)
REFERENCES pclass_table_02 (c_date) ON DELETE RESTRICT ON UPDATE SET NULL;

-- 测试 delete & NO ACTION
DELETE FROM pteacher_table_02 WHERE t_date = DATE '2020-09-04';
SELECT * FROM pstudent_table_02;

-- 测试 delete & RESTRICT ：合理报错
DELETE FROM pclass_table_02 WHERE c_date = DATE '2020-09-04';
SELECT * FROM pstudent_table_02;

-- 测试 update & CASCADE
UPDATE pteacher_table_02 SET t_date = DATE '2020-09-04' WHERE t_date = DATE '2020-09-08';
SELECT * FROM pstudent_table_02;

-- 测试 update & SET NULL
UPDATE pclass_table_02 SET c_date = DATE '2020-09-04' WHERE c_date = DATE '2020-09-08';
SELECT * FROM pstudent_table_02;

-- 查看 PG_CONSTRAINT 表中情况
SELECT conname, convalidated, confupdtype, confdeltype, confmatchtype
FROM pg_constraint WHERE conname IN ('fk_pstudent_table_02_tdate', 'fk_pstudent_table_02_cdate');

-- 删除外键表
DROP TABLE IF EXISTS pclass_table_02 CASCADE;
DROP TABLE IF EXISTS pteacher_table_02 CASCADE;
DROP TABLE IF EXISTS pstudent_table_02 CASCADE;
